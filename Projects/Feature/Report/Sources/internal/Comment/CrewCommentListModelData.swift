//
//  CrewCommentListModelData.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain
import UIComponent

/// 크루 댓글. 댓글 전체(B1-3, 크루장은 E6-7)와 크루 상세의 댓글 미리보기(B1)가 같이 쓴다.
/// ⋯ 메뉴(신고, 차단, 수정, 삭제)와 답글, 수정 입력까지 여기서 처리해 두 화면의 동작을 같게 둔다.
// 비동기 메서드가 메인 스레드 밖에서 상태를 바꾸면 화면 갱신이 빠질 수 있어 메인 액터에 묶는다.
@MainActor
@Observable
final class CrewCommentListModelData {
  // MARK: - internal property
  /// 크루 상세 미리보기에 보여줄 댓글 수 (답글은 부모 아래 함께)
  static let previewCount = 2

  let scheduleID: Int
  private(set) var comments: [CrewComment] = []
  /// 답글 포함 전체 수 (첫 페이지 응답)
  private(set) var totalCount = 0
  /// 첫 페이지를 받았는지. 받기 전에는 빈 목록 문구를 보여주지 않는다.
  private(set) var hasLoaded = false
  private(set) var isLoadingMore = false
  var isLoading = false
  var error: Error?
  var context: CrewCommentViewerContext = .unknown
  /// 위 입력 칸의 새 댓글
  var draft = ""
  /// 아래 입력 줄이 하는 일 (답글, 수정). nil 이면 입력 줄이 없다.
  private(set) var compose: CrewCommentComposeType?
  var composeText = ""
  private(set) var isSubmitting = false
  /// 열려 있는 ⋯ 메뉴
  var menu: CrewCommentMenuState?
  /// 신고 시트 대상
  var reportTarget: CrewContentReportTarget?

  var previewComments: [CrewComment] {
    Array(comments.prefix(Self.previewCount))
  }

  var isEmpty: Bool {
    hasLoaded && comments.isEmpty
  }

  var canSubmitDraft: Bool {
    draft.trimmedOrNil != nil && !isSubmitting && !context.isBlockedByLeader
  }

  var canSubmitCompose: Bool {
    guard let compose, let text = composeText.trimmedOrNil, !isSubmitting else { return false }
    if case .edit(let comment) = compose {
      // 고친 것이 없으면 저장할 필요가 없다.
      return text != comment.content
    }
    return !context.isBlockedByLeader
  }

  /// 아래 입력 줄 위 안내. 예) 흑석러버 님에게 답글
  var composeTitle: String {
    switch compose {
    case .reply(let parent): L10n.crewCommentReplyTo(parent.nickname)
    case .edit: L10n.crewCommentEditing
    case nil: ""
    }
  }

  var composePlaceholder: String {
    switch compose {
    case .reply: L10n.crewCommentReplyPlaceholder
    case .edit, nil: L10n.crewDetailCommentPlaceholder
    }
  }

  var composeButtonTitle: String {
    switch compose {
    case .edit: L10n.crewCommentSave
    case .reply, nil: L10n.crewCommentSubmit
    }
  }

  /// 지금 답글을 쓰고 있는 댓글
  var replyTargetID: Int? {
    guard case .reply(let parent) = compose else { return nil }
    return parent.id
  }

  // MARK: - private property
  private let crewScheduleUsecase: CrewScheduleUsecasable
  private let commentUsecase: CrewCommentUsecasable
  private let communityUsecase: CrewCommunityUsecasable
  /// 댓글 전체 화면은 크루 상세를 직접 받아 보는 사람 정보를 채운다. 상세 미리보기는 상세가 채워 준다.
  private let loadsViewer: Bool
  @ObservationIgnored private var cursor: Int?
  @ObservationIgnored private var hasNext = false

  // MARK: - life cycle
  init(
    scheduleID: Int,
    loadsViewer: Bool,
    crewScheduleUsecase: CrewScheduleUsecasable,
    commentUsecase: CrewCommentUsecasable,
    communityUsecase: CrewCommunityUsecasable
  ) {
    self.scheduleID = scheduleID
    self.loadsViewer = loadsViewer
    self.crewScheduleUsecase = crewScheduleUsecase
    self.commentUsecase = commentUsecase
    self.communityUsecase = communityUsecase
  }

  // MARK: - internal method

  /// 화면에 들어올 때마다 첫 페이지부터 다시 받는다. 다른 화면에서 쓴 댓글이 바로 보이게 하기 위해서다.
  func onAppear() async {
    await reload(showsLoading: !hasLoaded && loadsViewer)
  }

  /// 당겨서 새로고침
  func refresh() async {
    await reload(showsLoading: false)
  }

  /// 마지막 댓글이 보이면 다음 페이지를 받는다.
  func loadMoreIfNeeded(after comment: CrewComment) async {
    guard hasNext, !isLoadingMore, comment.id == comments.last?.id else { return }
    isLoadingMore = true
    defer { isLoadingMore = false }
    do {
      let page = try await commentUsecase.fetchComments(scheduleId: scheduleID, cursor: cursor)
      let knownIDs = Set(comments.map(\.id))
      comments += page.items.filter { !knownIDs.contains($0.id) }
      cursor = page.cursor
      hasNext = page.hasNext
    } catch {
      guard !Self.isCancellation(error) else { return }
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
    }
  }

  /// 위 입력 칸의 새 댓글을 올린다. 성공하면 맨 위에 붙인다 (최신순).
  func submitDraft() async -> Bool {
    guard canSubmitDraft else { return false }
    isSubmitting = true
    defer { isSubmitting = false }
    do {
      let comment = try await commentUsecase.createComment(scheduleId: scheduleID, content: draft, parentCommentId: nil)
      comments.insert(comment, at: 0)
      totalCount += 1
      draft = ""
      return true
    } catch {
      handleWriteError(error)
      return false
    }
  }

  func startReply(to comment: CrewComment) {
    guard context.canReply(to: comment) else { return }
    if compose != .reply(parent: comment) {
      composeText = ""
    }
    compose = .reply(parent: comment)
  }

  func cancelCompose() {
    compose = nil
    composeText = ""
  }

  /// 아래 입력 줄의 답글, 수정을 보낸다.
  func submitCompose() async {
    guard canSubmitCompose, let compose else { return }
    isSubmitting = true
    defer { isSubmitting = false }
    do {
      switch compose {
      case .reply(let parent):
        let reply = try await commentUsecase.createComment(scheduleId: scheduleID, content: composeText, parentCommentId: parent.id)
        replaceComment(id: parent.id) { $0.replacingReplies($0.replies + [reply]) }
        totalCount += 1
      case .edit(let comment):
        let edited = try await commentUsecase.updateComment(scheduleId: scheduleID, commentId: comment.id, content: composeText)
        // 수정 응답에는 답글이 없을 수 있어 화면에 있던 답글을 그대로 둔다.
        replaceComment(id: comment.id) { edited.replacingReplies($0.replies) }
      }
      cancelCompose()
    } catch {
      handleWriteError(error)
    }
  }

  func openMenu(for comment: CrewComment) {
    let items = context.menuItems(for: comment)
    guard !items.isEmpty else { return }
    menu = CrewCommentMenuState(comment: comment, items: items)
  }

  func closeMenu() {
    menu = nil
  }

  func select(_ item: CrewCommentMenuItemType, for comment: CrewComment) {
    menu = nil
    switch item {
    case .report:
      reportTarget = CrewContentReportTarget(comment: comment)
    case .block:
      confirmBlock(comment)
    case .edit:
      compose = .edit(comment: comment)
      composeText = comment.content
    case .delete:
      confirmDelete(comment)
    }
  }

  // MARK: - private method

  private func reload(showsLoading: Bool) async {
    if showsLoading { isLoading = true }
    defer { if showsLoading { isLoading = false } }
    do {
      if loadsViewer {
        async let schedule = crewScheduleUsecase.fetchSchedule(id: scheduleID)
        async let page = commentUsecase.fetchComments(scheduleId: scheduleID, cursor: nil)
        let (loadedSchedule, firstPage) = try await (schedule, page)
        context = CrewCommentViewerContext(schedule: loadedSchedule)
        apply(firstPage: firstPage)
      } else {
        apply(firstPage: try await commentUsecase.fetchComments(scheduleId: scheduleID, cursor: nil))
      }
    } catch {
      guard !Self.isCancellation(error) else { return }
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
    }
  }

  private func apply(firstPage page: CrewCursorPage<CrewComment>) {
    comments = page.items
    totalCount = page.totalCount ?? page.items.reduce(0) { $0 + 1 + $1.replies.count }
    cursor = page.cursor
    hasNext = page.hasNext
    hasLoaded = true
  }

  private func confirmDelete(_ comment: CrewComment) {
    MercuryAlert.shared.present(
      type: .cancallable(
        information: AlertCancellableInformation(
          title: L10n.crewCommentDeleteTitle,
          description: "",
          confirmButtonTitle: L10n.crewCommentDelete,
          cancelButtonTitle: L10n.commonClose,
          onConfirm: { [weak self] in
            Task { await self?.delete(comment) }
          },
          onCancel: { }
        )
      )
    )
  }

  private func delete(_ comment: CrewComment) async {
    do {
      try await commentUsecase.deleteComment(scheduleId: scheduleID, commentId: comment.id)
      removeComment(comment)
    } catch {
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
    }
  }

  private func confirmBlock(_ comment: CrewComment) {
    let confirmType = context.blockConfirmType(target: comment)
    MercuryAlert.shared.present(
      type: .cancallable(
        information: AlertCancellableInformation(
          title: L10n.crewBlockConfirmTitle(comment.nickname),
          description: confirmType.message,
          confirmButtonTitle: L10n.crewCommentBlock,
          cancelButtonTitle: L10n.commonClose,
          onConfirm: { [weak self] in
            Task { await self?.block(comment) }
          },
          onCancel: { }
        )
      )
    )
  }

  /// 차단하면 그 사람의 댓글과 답글을 서버가 빼므로 첫 페이지부터 다시 받는다.
  private func block(_ comment: CrewComment) async {
    do {
      _ = try await communityUsecase.blockUser(targetUserId: comment.userId)
      MercuryToast.shared.present(title: L10n.crewBlockConfirmDone(comment.nickname), toastType: .common)
      if case .reply(let parent) = compose, parent.userId == comment.userId {
        cancelCompose()
      }
      await reload(showsLoading: false)
    } catch {
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
    }
  }

  /// 크루장이 나를 차단했으면 입력을 막고 알린다. 그 밖의 오류는 팝업으로.
  private func handleWriteError(_ error: Error) {
    if let serverError = error as? CrewServerError, serverError.code == .crewBlocked {
      context.isBlockedByLeader = true
      draft = ""
      cancelCompose()
      MercuryToast.shared.present(title: L10n.crewCommentBlocked, toastType: .urgent)
      return
    }
    self.error = error.toMercuryError() ?? MercuryError(.unknown)
  }

  /// 일반 댓글이든 답글이든 ID 로 찾아 바꾼다.
  private func replaceComment(id: Int, transform: (CrewComment) -> CrewComment) {
    comments = comments.map { comment in
      if comment.id == id {
        return transform(comment)
      }
      guard comment.replies.contains(where: { $0.id == id }) else { return comment }
      return comment.replacingReplies(comment.replies.map { $0.id == id ? transform($0) : $0 })
    }
  }

  /// 지운 댓글을 빼고 수를 줄인다. 일반 댓글을 지우면 그 답글도 함께 빠진다.
  private func removeComment(_ target: CrewComment) {
    if let index = comments.firstIndex(where: { $0.id == target.id }) {
      totalCount = max(totalCount - 1 - comments[index].replies.count, 0)
      comments.remove(at: index)
      return
    }
    replaceComment(id: target.parentCommentId ?? target.id) { parent in
      parent.replacingReplies(parent.replies.filter { $0.id != target.id })
    }
    totalCount = max(totalCount - 1, 0)
  }

  private static func isCancellation(_ error: Error) -> Bool {
    if error is CancellationError { return true }
    if let urlError = error as? URLError, urlError.code == .cancelled { return true }
    return false
  }
}
