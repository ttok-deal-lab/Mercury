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

@Observable
final class CrewDetailModelData {
  // MARK: - internal property
  let scheduleID: Int
  var schedule: CrewSchedule?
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
    return CrewDetailBottomActionType(status: displayStatus, schedule: schedule)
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

  // MARK: - private property
  private let crewScheduleUsecase: CrewScheduleUsecasable
  @ObservationIgnored private var isUpdatingOpenAlarm = false

  // MARK: - life cycle
  init(scheduleID: Int, crewScheduleUsecase: CrewScheduleUsecasable) {
    self.scheduleID = scheduleID
    self.crewScheduleUsecase = crewScheduleUsecase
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

  // MARK: - private method

  private func load(showsLoading: Bool) async {
    if showsLoading { isLoading = true }
    defer { if showsLoading { isLoading = false } }
    do {
      schedule = try await crewScheduleUsecase.fetchSchedule(id: scheduleID)
    } catch {
      guard !Self.isCancellation(error) else { return }
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
    }
  }

  private static func isCancellation(_ error: Error) -> Bool {
    if error is CancellationError { return true }
    if let urlError = error as? URLError, urlError.code == .cancelled { return true }
    return false
  }
}
