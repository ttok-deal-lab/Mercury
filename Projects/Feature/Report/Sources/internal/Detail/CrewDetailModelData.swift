//
//  CrewDetailModelData.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain
import UIComponent

// 비동기 응답이 화면 상태를 메인 밖에서 동시에 바꾸지 않게 메인 액터에서 갱신한다.
@Observable
@MainActor
final class CrewDetailModelData {
  // MARK: - internal property
  let scheduleID: Int
  /// 내 크루 취소/환불 카드에서 들어온 상세 (C2-4). 기록을 보는 화면이라 하단 버튼이 없다.
  let isCancelRecord: Bool
  var schedule: CrewSchedule?
  /// 취소 기록의 환불 내역. 상세 응답에 없어 참가 상세에서 받는다.
  var refund: CrewMatchRefund?
  /// 보고서 섹션 (임장 완료 크루만)
  var reportTab: CrewReportTab?
  var isLoading = false
  var error: Error?

  /// 보는 사람 기준 표시 상태 (큰 라벨, 하단 버튼의 기준)
  var displayStatus: CrewMemberDisplayStatusType? {
    schedule.map { CrewMemberDisplayStatusType(schedule: $0) }
  }

  var countdown: CrewCountdownType? {
    guard let schedule, let displayStatus else { return nil }
    return CrewCountdownType(status: displayStatus, schedule: schedule)
  }

  var bottomAction: CrewDetailBottomActionType {
    guard let schedule, let displayStatus else { return .none }
    return CrewDetailBottomActionType(status: displayStatus, schedule: schedule, isCancelRecord: isCancelRecord)
  }

  /// 제목 아래 최신 공지 (C3). 서버는 크루장과 참가 확정 크루원에게만 준다.
  var latestNotice: CrewScheduleNotice? {
    isCancelRecord ? nil : schedule?.latestNotice
  }

  /// 취소 기록에는 위쪽 대상 물건 요약이 없다 (C2-4).
  var showsPropertySummary: Bool {
    !isCancelRecord && schedule?.properties.isEmpty == false
  }

  /// 모임 장소가 공개됐고 지도나 주소가 있으면 크루 소개 아래에 지도와 주소 복사를 둔다 (C3).
  var showsMeetingPlace: Bool {
    guard let schedule, schedule.meetingPlace?.isEmpty == false else { return false }
    let hasCoordinate = schedule.meetingPlaceLatitude != nil && schedule.meetingPlaceLongitude != nil
    return hasCoordinate || schedule.meetingPlaceAddress?.isEmpty == false
  }

  /// 환불 안내 상자의 환불 문장. 날짜 다음에 줄을 바꾼다.
  var refundText: String? {
    CrewRefundText.sentence(refund, separator: "\n")
  }

  /// 환불 안내 상자의 사유 줄
  var cancelReasonText: String? {
    guard isCancelRecord, let schedule, let displayStatus else { return nil }
    return CrewCancelReasonText.text(schedule: schedule, status: displayStatus)
  }

  /// 보여줄 내용이 있는 탭. 대상 물건도 글도 없는 크루는 대상 물건 탭이 없다.
  var sections: [CrewDetailSectionType] {
    CrewDetailSectionType.allCases.filter { $0 != .property || hasTarget }
  }

  var hasTarget: Bool {
    guard let schedule else { return false }
    return !schedule.properties.isEmpty || schedule.targetNote?.isEmpty == false
  }

  var shareURL: URL? {
    CrewShareLink.url(scheduleID: scheduleID)
  }

  /// 참가 신청 시트(B3)에 넘긴다.
  var crewMatchUsecase: CrewMatchUsecasable {
    crewUsecases.match
  }

  // MARK: - private property
  private let crewScheduleUsecase: CrewScheduleUsecasable
  private let crewUsecases: ReportCrewUsecases
  @ObservationIgnored private var isUpdatingOpenAlarm = false

  // MARK: - life cycle
  init(
    scheduleID: Int,
    isCancelRecord: Bool,
    crewScheduleUsecase: CrewScheduleUsecasable,
    crewUsecases: ReportCrewUsecases
  ) {
    self.scheduleID = scheduleID
    self.isCancelRecord = isCancelRecord
    self.crewScheduleUsecase = crewScheduleUsecase
    self.crewUsecases = crewUsecases
  }

  // MARK: - internal method

  /// 화면에 들어올 때마다 다시 받는다. 신청, 결제, 취소를 하고 돌아오면 상태가 바뀌어 있기 때문이다.
  func onAppear() async {
    await load(showsLoading: schedule == nil)
  }

  /// 당겨서 새로고침
  func refresh() async {
    await load(showsLoading: false)
  }

  /// 모집예정 크루의 오픈 알림을 신청하거나 취소한다.
  func toggleOpenAlarm() async {
    guard let schedule, let viewer = schedule.viewer, !isUpdatingOpenAlarm else { return }
    isUpdatingOpenAlarm = true
    defer { isUpdatingOpenAlarm = false }
    let turnsOn = !viewer.isOpenAlarmed
    do {
      let isOn = try await crewScheduleUsecase.setOpenAlarm(scheduleId: scheduleID, isOn: turnsOn)
      MercuryToast.shared.present(
        title: isOn ? L10n.crewDetailOpenAlarmOn : L10n.crewDetailOpenAlarmOff,
        toastType: .common
      )
      await load(showsLoading: false)
    } catch {
      // 그 사이 모집이 시작됐으면 신청할 수 없다. 최신 상태로 바꿔 '참가 신청하기' 가 보이게 한다.
      await load(showsLoading: false)
      if self.schedule?.status == .upcoming {
        self.error = error.toMercuryError() ?? MercuryError(.unknown)
      }
    }
  }

  /// 결제 대기 신청을 취소한다. 취소한 뒤 상세를 다시 받아 하단 버튼을 '참가 신청하기' 로 돌린다.
  func cancelApply() async -> CrewCancelJoinEventType? {
    guard let matchID = schedule?.viewer?.match?.matchId, !isLoading else { return nil }
    isLoading = true
    defer { isLoading = false }
    do {
      _ = try await crewUsecases.match.cancelMatch(matchId: matchID, reason: nil, note: nil)
      await load(showsLoading: false)
      return .cancelled
    } catch let serverError as CrewServerError where serverError.code == .crewMatchNotCancellable {
      return .notCancellable
    } catch {
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
      return nil
    }
  }

  // MARK: - private method

  private func load(showsLoading: Bool) async {
    if showsLoading { isLoading = true }
    defer { if showsLoading { isLoading = false } }
    do {
      schedule = try await crewScheduleUsecase.fetchSchedule(id: scheduleID)
    } catch {
      guard !Self.isCancellation(error) else { return }
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
      return
    }
    await loadRefundIfNeeded()
    await loadReportTabIfNeeded()
  }

  /// 보고서는 임장이 끝난 크루에만 있다. 못 받아도 상세는 보여줄 수 있어 오류 팝업을 띄우지 않는다.
  private func loadReportTabIfNeeded() async {
    guard schedule?.status == .completed else {
      reportTab = nil
      return
    }
    if let reportTab = try? await crewUsecases.report.fetchReportTab(scheduleId: scheduleID) {
      self.reportTab = reportTab
    }
  }

  /// 환불 내역을 못 받아도 크루 정보는 보여줄 수 있어 오류 팝업을 띄우지 않는다.
  private func loadRefundIfNeeded() async {
    guard isCancelRecord, let matchID = schedule?.viewer?.match?.matchId else { return }
    refund = try? await crewUsecases.match.fetchMatch(id: matchID).refund
  }

  private static func isCancellation(_ error: Error) -> Bool {
    if error is CancellationError { return true }
    if let urlError = error as? URLError, urlError.code == .cancelled { return true }
    return false
  }
}
