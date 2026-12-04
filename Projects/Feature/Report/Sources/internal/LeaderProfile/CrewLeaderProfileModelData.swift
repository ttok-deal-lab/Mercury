//
//  CrewLeaderProfileModelData.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain
import UIComponent

/// 크루장 프로필 (B2, B2-1, B2-2)
// 비동기 메서드가 메인 스레드 밖에서 상태를 바꾸면 화면 갱신이 빠질 수 있어 메인 액터에 묶는다.
@MainActor
@Observable
final class CrewLeaderProfileModelData {
  // MARK: - internal property
  let leaderUserID: Int
  private(set) var leader: CrewLeaderInfo?
  private(set) var selectedSection: CrewLeaderProfileSectionType
  private(set) var recruiting = CrewLeaderProfilePage<CrewSchedule>()
  private(set) var completed = CrewLeaderProfilePage<CrewSchedule>()
  private(set) var reviews = CrewLeaderProfilePage<CrewReview>()
  private(set) var isLoadingMore = false
  var isLoading = false
  var error: Error?
  /// 답글을 쓰고 있는 리뷰 (내 프로필)
  private(set) var replyTarget: CrewReview?
  var replyText = ""
  private(set) var isSubmittingReply = false

  /// 내 프로필이면 리뷰에 '답글 달기' 가 보인다.
  var isMyProfile: Bool {
    CrewSignedInUser.id == leaderUserID
  }

  var canSubmitReply: Bool {
    replyTarget != nil && replyText.trimmedOrNil != nil && !isSubmittingReply
  }

  var shareURL: URL? {
    CrewLeaderShareLink.url(leaderUserID: leaderUserID)
  }

  /// 지금 탭의 줄. 받은 목록이 비었으면 빈 목록 문구 한 줄
  var rows: [CrewLeaderProfileRowType] {
    switch selectedSection {
    case .recruiting:
      recruiting.isEmpty ? [.empty(.recruiting)] : recruiting.items.map { .crew($0, section: .recruiting) }
    case .completed:
      completed.isEmpty ? [.empty(.completed)] : completed.items.map { .crew($0, section: .completed) }
    case .review:
      reviews.isEmpty ? [.empty(.review)] : reviews.items.map { .review($0) }
    }
  }

  // MARK: - private property
  private let crewLeaderUsecase: CrewLeaderUsecasable
  private let reviewUsecase: CrewReviewUsecasable

  // MARK: - life cycle
  init(
    leaderUserID: Int,
    opensReviews: Bool,
    crewLeaderUsecase: CrewLeaderUsecasable,
    reviewUsecase: CrewReviewUsecasable
  ) {
    self.leaderUserID = leaderUserID
    self.selectedSection = opensReviews ? .review : .recruiting
    self.crewLeaderUsecase = crewLeaderUsecase
    self.reviewUsecase = reviewUsecase
  }

  // MARK: - internal method

  /// 처음 들어올 때만 받는다. 크루 상세에 다녀와도 탭과 스크롤을 그대로 둔다.
  func onAppear() async {
    guard leader == nil else { return }
    isLoading = true
    defer { isLoading = false }
    do {
      async let leader = crewLeaderUsecase.fetchCrewLeader(userId: leaderUserID)
      async let firstPage: Void = loadFirstPage(of: selectedSection)
      self.leader = try await leader
      try await firstPage
    } catch {
      guard !Self.isCancellation(error) else { return }
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
    }
  }

  /// 당겨서 새로고침: 프로필과 지금 탭을 다시 받고, 다른 탭은 다시 고를 때 받는다.
  func refresh() async {
    do {
      leader = try await crewLeaderUsecase.fetchCrewLeader(userId: leaderUserID)
      recruiting.reset()
      completed.reset()
      reviews.reset()
      try await loadFirstPage(of: selectedSection)
    } catch {
      guard !Self.isCancellation(error) else { return }
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
    }
  }

  func select(_ section: CrewLeaderProfileSectionType) async {
    selectedSection = section
    guard !hasLoaded(section) else { return }
    do {
      try await loadFirstPage(of: section)
    } catch {
      guard !Self.isCancellation(error) else { return }
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
    }
  }

  /// 목록 끝 근처까지 내려오면 지금 탭의 다음 페이지를 받는다.
  func loadMore() async {
    guard !isLoadingMore, hasNext(selectedSection) else { return }
    let section = selectedSection
    isLoadingMore = true
    defer { isLoadingMore = false }
    do {
      switch section {
      case .recruiting:
        recruiting.append(try await fetchSchedules(tab: .recruiting, cursor: recruiting.cursor))
      case .completed:
        completed.append(try await fetchSchedules(tab: .completed, cursor: completed.cursor))
      case .review:
        reviews.append(try await reviewUsecase.fetchReviews(leaderUserId: leaderUserID, cursor: reviews.cursor))
      }
    } catch {
      guard !Self.isCancellation(error) else { return }
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
    }
  }

  func startReply(to review: CrewReview) {
    guard isMyProfile, review.leaderReply == nil else { return }
    if replyTarget?.id != review.id {
      replyText = ""
    }
    replyTarget = review
  }

  func cancelReply() {
    replyTarget = nil
    replyText = ""
  }

  /// 크루장 답글은 리뷰마다 한 번. 이미 달았으면(409) 목록을 다시 받아 답글을 보여준다.
  func submitReply() async {
    guard canSubmitReply, let replyTarget, let content = replyText.trimmedOrNil else { return }
    isSubmittingReply = true
    defer { isSubmittingReply = false }
    do {
      let replied = try await reviewUsecase.replyToReview(id: replyTarget.id, content: content)
      reviews.update(replied)
      cancelReply()
    } catch let serverError as CrewServerError where serverError.statusCode == 409 {
      cancelReply()
      try? await loadFirstPage(of: .review)
    } catch {
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
    }
  }

  // MARK: - private method

  private func hasLoaded(_ section: CrewLeaderProfileSectionType) -> Bool {
    switch section {
    case .recruiting: recruiting.hasLoaded
    case .completed: completed.hasLoaded
    case .review: reviews.hasLoaded
    }
  }

  private func hasNext(_ section: CrewLeaderProfileSectionType) -> Bool {
    switch section {
    case .recruiting: recruiting.hasNext
    case .completed: completed.hasNext
    case .review: reviews.hasNext
    }
  }

  private func loadFirstPage(of section: CrewLeaderProfileSectionType) async throws {
    switch section {
    case .recruiting:
      recruiting.replace(with: try await fetchSchedules(tab: .recruiting, cursor: nil))
    case .completed:
      completed.replace(with: try await fetchSchedules(tab: .completed, cursor: nil))
    case .review:
      reviews.replace(with: try await reviewUsecase.fetchReviews(leaderUserId: leaderUserID, cursor: nil))
    }
  }

  private func fetchSchedules(tab: CrewLeaderProfileTabType, cursor: Int?) async throws -> CrewCursorPage<CrewSchedule> {
    try await crewLeaderUsecase.fetchLeaderSchedules(leaderUserId: leaderUserID, tab: tab, cursor: cursor)
  }

  private static func isCancellation(_ error: Error) -> Bool {
    if error is CancellationError { return true }
    if let urlError = error as? URLError, urlError.code == .cancelled { return true }
    return false
  }
}
