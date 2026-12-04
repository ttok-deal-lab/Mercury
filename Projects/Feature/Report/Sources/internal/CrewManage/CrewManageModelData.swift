//
//  CrewManageModelData.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain
import UIComponent

/// 모집 관리 (E6-1 모집예정·모집중, E6-2 성사·임장 완료, E6-8 크루 취소·미성사).
/// 크루, 크루원, 크루장 공지를 함께 받고 상태에 따라 요약 줄, 크루원 줄, 하단 버튼을 정한다.
// 비동기 메서드가 메인 스레드 밖에서 상태를 바꾸면 화면 갱신이 빠질 수 있어 메인 액터에 묶는다.
@MainActor
@Observable
final class CrewManageModelData {
  // MARK: - internal property
  let scheduleID: Int
  private(set) var schedule: CrewSchedule?
  private(set) var matches: [CrewMatch] = []
  /// 최신순 첫 페이지
  private(set) var notices: [CrewScheduleNotice] = []
  private(set) var noticeCount = 0
  var isLoading = false
  var error: Error?

  /// 모집 관리 첫 화면에 보여주는 크루원 수 (나머지는 전체보기 E6-5)
  static let previewMemberCount = 4

  var status: ReportCrewStatusType? {
    schedule.map { ReportCrewStatusType($0.status) }
  }

  var countdown: CrewCountdownType? {
    guard let schedule, let status else { return nil }
    return CrewCountdownType(status: status, schedule: schedule)
  }

  var bottomAction: CrewManageBottomActionType {
    status.map(CrewManageBottomActionType.init(status:)) ?? .none
  }

  /// 크루 취소, 미성사 (E6-8)
  var isCancelled: Bool {
    status == .cancelled || status == .failed
  }

  /// 모집예정, 모집 중, 성사만 취소할 수 있다 (서버도 그 밖은 400).
  var canCancel: Bool {
    status == .upcoming || status == .recruiting || status == .success
  }

  /// 취소된 크루는 공지를 보여주지 않는다.
  var showsNotices: Bool {
    !isCancelled && status != .draft
  }

  /// 임장 완료 뒤에는 공지를 쓸 수 없다.
  var canWriteNotice: Bool {
    status == .upcoming || status == .recruiting || status == .success
  }

  var latestNotice: CrewScheduleNotice? {
    notices.first
  }

  /// 크루장 공지만 고치고 지울 수 있다 (자동 공지 제외).
  var canEditLatestNotice: Bool {
    canWriteNotice && latestNotice?.authorType == .leader
  }

  var isEditLocked: Bool {
    CrewEditLockPolicy.isLocked(meetingStartAt: schedule?.meetingStartAt)
  }

  var shareURL: URL? {
    CrewShareLink.url(scheduleID: scheduleID)
  }

  /// 크루 취소, 미성사로 돌려받은 크루원 (E6-8)
  var refundedMatches: [CrewMatch] {
    matches.filter(\.isCrewCancelRefund)
  }

  /// E6-8: 환불한 크루원 전체. 그 밖: 취소되지 않은 크루원 앞 4명
  var memberItems: [CrewManageMemberItem] {
    if isCancelled {
      return refundedMatches.map { CrewManageMemberItem(match: $0) }
    }
    // 성사, 임장 완료는 인원만 보여준다 (E6-2).
    let showsDetail = status == .upcoming || status == .recruiting
    return activeMatches
      .prefix(Self.previewMemberCount)
      .map { CrewManageMemberItem(match: $0, showsDetail: showsDetail) }
  }

  /// 미리보기에서 빠진 크루원(4명 넘음, 취소한 크루원)이 있으면 전체보기를 보인다.
  var hasMoreMembers: Bool {
    !isCancelled && matches.count > memberItems.count
  }

  /// 요약 상자 위쪽. 예) 5/10명. 취소된 크루는 환불한 인원
  var seatText: String {
    guard let schedule else { return "" }
    let current = isCancelled ? refundedHeadcount : schedule.currentParticipants
    return CrewFormat.seat(current: current, capacity: schedule.maxParticipants)
  }

  var infoRows: [CrewManageInfoRow] {
    guard let schedule, let status else { return [] }
    switch status {
    case .draft:
      return []
    case .upcoming:
      return [recruitPeriodRow(schedule), meetingRow(schedule, showsEnd: false)].compactMap { $0 }
    case .recruiting:
      return [
        CrewManageInfoRow(label: L10n.crewStatusPendingPayment, value: CrewFormat.people(schedule.pendingParticipants)),
        recruitPeriodRow(schedule),
        meetingRow(schedule, showsEnd: false)
      ].compactMap { $0 }
    case .success, .completed:
      return [placeRow(schedule), meetingRow(schedule, showsEnd: true)].compactMap { $0 }
    case .failed, .cancelled:
      return [
        CrewManageInfoRow(label: L10n.reportLeaderCenterFilterCancelled, value: cancelText(schedule, status: status)),
        CrewManageInfoRow(
          label: L10n.crewManageRefund,
          value: refundedHeadcount > 0 ? L10n.crewManageRefundAll(refundedHeadcount) : L10n.crewManageRefundNone
        ),
        meetingRow(schedule, showsEnd: false)
      ].compactMap { $0 }
    }
  }

  // MARK: - private property
  private let crewScheduleUsecase: CrewScheduleUsecasable
  private let operationUsecase: CrewOperationUsecasable
  private let noticeUsecase: CrewNoticeUsecasable

  /// 결제 대기, 참가 확정, 임장 완료 (신청순)
  private var activeMatches: [CrewMatch] {
    matches.filter { $0.status?.isParticipating ?? true }
  }

  private var refundedHeadcount: Int {
    refundedMatches.reduce(0) { $0 + $1.participantCount }
  }

  // MARK: - life cycle
  init(
    scheduleID: Int,
    crewScheduleUsecase: CrewScheduleUsecasable,
    operationUsecase: CrewOperationUsecasable,
    noticeUsecase: CrewNoticeUsecasable
  ) {
    self.scheduleID = scheduleID
    self.crewScheduleUsecase = crewScheduleUsecase
    self.operationUsecase = operationUsecase
    self.noticeUsecase = noticeUsecase
  }

  // MARK: - internal method

  /// 들어올 때마다 다시 받는다. 글 수정, 공지 작성, 크루원 결제·취소로 내용이 바뀌어 있기 때문이다.
  func onAppear() async {
    await load(showsLoading: schedule == nil)
  }

  /// 당겨서 새로고침
  func refresh() async {
    await load(showsLoading: false)
  }

  /// 크루 취소 (E6-3). 크루원은 전액 환불, 결제 대기 신청은 취소된다.
  /// 성공하면 true: 화면은 크루장 센터 '취소' 칩으로 간다 (취소 화면 E6-8 은 그 카드에서 연다).
  func cancelRecruit() async -> Bool {
    isLoading = true
    defer { isLoading = false }
    do {
      try await operationUsecase.cancelSchedule(scheduleId: scheduleID, reason: nil)
      MercuryToast.shared.present(title: L10n.crewManageCancelDone, toastType: .common)
      NotificationCenter.default.post(name: .crewScheduleDidCancel, object: scheduleID)
      return true
    } catch {
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
      return false
    }
  }

  /// 임장 완료 처리 (E6-2). 성공하면 true (크루장 보고서 등록 E7 로 간다)
  func complete() async -> Bool {
    isLoading = true
    defer { isLoading = false }
    do {
      try await operationUsecase.completeSchedule(scheduleId: scheduleID)
      await load(showsLoading: false)
      return true
    } catch {
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
      return false
    }
  }

  func deleteNotice(_ notice: CrewScheduleNotice) async {
    isLoading = true
    defer { isLoading = false }
    do {
      try await noticeUsecase.deleteNotice(scheduleId: scheduleID, noticeId: notice.id)
      MercuryToast.shared.present(title: L10n.crewManageNoticeDeleted, toastType: .common)
      await loadNotices()
    } catch {
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
    }
  }

  /// 임장 시작부터 완료할 수 있다 (서버도 임장 시작 전은 400).
  func canComplete(now: Date = Date()) -> Bool {
    guard let meetingStartAt = schedule?.meetingStartAt else { return false }
    return now >= meetingStartAt
  }

  // MARK: - private method

  private func load(showsLoading: Bool) async {
    if showsLoading { isLoading = true }
    defer { if showsLoading { isLoading = false } }
    do {
      async let scheduleTask = crewScheduleUsecase.fetchSchedule(id: scheduleID)
      async let membersTask = operationUsecase.fetchCrewMembers(scheduleId: scheduleID, filter: nil)
      schedule = try await scheduleTask
      matches = try await membersTask.matches
    } catch {
      guard !Self.isCancellation(error) else { return }
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
      return
    }
    if showsNotices {
      await loadNotices()
    }
  }

  /// 공지는 없어도 화면을 보여줄 수 있어 실패하면 비워 둔다.
  private func loadNotices() async {
    guard let page = try? await noticeUsecase.fetchNotices(scheduleId: scheduleID, cursor: nil) else { return }
    notices = page.items
    noticeCount = page.totalCount ?? page.items.count
  }

  private func recruitPeriodRow(_ schedule: CrewSchedule) -> CrewManageInfoRow? {
    guard let end = schedule.recruitEndAt else { return nil }
    let value: String
    if let start = schedule.recruitStartAt ?? schedule.publishedAt {
      value = CrewFormat.recruitPeriod(start: start, end: end)
    } else {
      value = CrewFormat.deadline(end)
    }
    return CrewManageInfoRow(label: L10n.crewDetailRecruitPeriod, value: value)
  }

  /// 예) 2026.10.25(일) 10:00, 성사 뒤에는 끝 시각까지 2026.10.21(수) 19:00~21:00
  private func meetingRow(_ schedule: CrewSchedule, showsEnd: Bool) -> CrewManageInfoRow? {
    guard let start = schedule.meetingStartAt else { return nil }
    let value = showsEnd
      ? CrewFormat.meetingPeriod(start: start, end: schedule.meetingEndAt)
      : CrewFormat.detailDateTime(start)
    return CrewManageInfoRow(label: L10n.crewCreateFieldDate, value: value, isEmphasized: true)
  }

  private func placeRow(_ schedule: CrewSchedule) -> CrewManageInfoRow? {
    guard let place = schedule.meetingPlace?.trimmedOrNil else { return nil }
    return CrewManageInfoRow(label: L10n.crewDetailPlace, value: place)
  }

  /// 예) 10.16(금) 크루장 취소, 10.16(금) 운영 사정 취소, 10.22(목) 미성사
  private func cancelText(_ schedule: CrewSchedule, status: ReportCrewStatusType) -> String {
    let date = status == .failed
      ? schedule.closedAt ?? schedule.cancelledAt ?? schedule.recruitEndAt
      : schedule.cancelledAt
    let dateText = date.map(CrewFormat.shortDate) ?? ""
    let text: String
    if status == .failed {
      text = L10n.crewManageCancelFailed(dateText)
    } else if schedule.cancelledBy == .operator {
      text = L10n.crewManageCancelByOperator(dateText)
    } else {
      text = L10n.crewManageCancelByLeader(dateText)
    }
    return text.trimmingCharacters(in: .whitespaces)
  }

  private static func isCancellation(_ error: Error) -> Bool {
    if error is CancellationError { return true }
    if let urlError = error as? URLError, urlError.code == .cancelled { return true }
    return false
  }
}
