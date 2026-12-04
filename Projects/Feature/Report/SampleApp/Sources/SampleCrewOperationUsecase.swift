//
//  SampleCrewOperationUsecase.swift
//  ReportSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 샘플앱용 CrewOperationUsecasable. 화면을 만드는 story 에서 필요한 응답을 채운다.
final class SampleCrewOperationUsecase: CrewOperationUsecasable, @unchecked Sendable {
  static let shared = SampleCrewOperationUsecase()

  /// 봉천임장왕(9)이 만든 크루. 와이어프레임 D4 의 칩 건수와 같게 상태를 섞었다.
  private lazy var mySchedules: [CrewSchedule] = {
    let mine = SampleCrewFixture.publicSchedules.filter { $0.crewLeaderUserId == 9 }
    let draft = SampleCrewFixture.schedule(
      id: 9101, title: "신림 재개발 구역 임장", status: .draft, city: "관악구", district: "신림동",
      meetingInDays: 21, capacity: 6, current: 0, cost: 20_000, deadlineInDays: 14, propertyCount: 2,
      leader: SampleCrewFixture.bongcheonKing
    )
    let completed = SampleCrewFixture.schedule(
      id: 9102, title: "상도 래미안 시세 비교", status: .completed, city: "동작구", district: "상도동",
      meetingInDays: -12, capacity: 6, current: 4, cost: 10_000, deadlineInDays: -16, propertyCount: 2,
      leader: SampleCrewFixture.bongcheonKing
    )
    let cancelled = SampleCrewFixture.schedule(
      id: 9103, title: "흑석 뉴타운 재개발 임장", status: .cancelled, city: "동작구", district: "흑석동",
      meetingInDays: -3, capacity: 10, current: 2, cost: 25_000, deadlineInDays: -6, propertyCount: 3,
      leader: SampleCrewFixture.bongcheonKing
    )
    return [draft] + mine + [completed, cancelled]
  }()

  private func tab(of status: CrewScheduleStatusType?) -> CrewLeaderScheduleTabType? {
    switch status {
    case .draft: .draft
    case .recruiting, .upcoming: .recruiting
    case .closed, .completed: .done
    case .cancelled, .failed: .cancelled
    case .deleted, .none: nil
    }
  }

  func prefill(propertyIds: [Int]) async throws -> CrewSchedulePrefill {
    throw SampleUnavailableError(function: "prefill")
  }

  func createSchedule(_ draft: CrewScheduleDraft) async throws -> CrewSchedule {
    throw SampleUnavailableError(function: "createSchedule")
  }

  func updateSchedule(scheduleId: Int, draft: CrewScheduleDraft, scope: CrewScheduleEditScopeType) async throws -> CrewSchedule {
    throw SampleUnavailableError(function: "updateSchedule")
  }

  func setProperties(scheduleId: Int, propertyIds: [Int]) async throws -> CrewSchedule {
    throw SampleUnavailableError(function: "setProperties")
  }

  func publish(scheduleId: Int) async throws -> CrewSchedule {
    throw SampleUnavailableError(function: "publish")
  }

  func deleteSchedule(scheduleId: Int) async throws {
    throw SampleUnavailableError(function: "deleteSchedule")
  }

  func cancelSchedule(scheduleId: Int, reason: String?) async throws {
    throw SampleUnavailableError(function: "cancelSchedule")
  }

  func completeSchedule(scheduleId: Int) async throws {
    throw SampleUnavailableError(function: "completeSchedule")
  }

  func fetchMySchedules(tab: CrewLeaderScheduleTabType?, cursor: Int?) async throws -> CrewCursorPage<CrewSchedule> {
    let items = mySchedules.filter { tab == nil || self.tab(of: $0.status) == tab }
    return CrewCursorPage(items: items, hasNext: false, cursor: nil, totalCount: items.count)
  }

  func fetchSummary() async throws -> CrewLeaderScheduleSummary {
    var tabCounts: [CrewLeaderScheduleTabType: Int] = [:]
    var statusCounts: [CrewScheduleStatusType: Int] = [:]
    for schedule in mySchedules {
      if let tab = tab(of: schedule.status) { tabCounts[tab, default: 0] += 1 }
      if let status = schedule.status { statusCounts[status, default: 0] += 1 }
    }
    let operating = mySchedules.filter { $0.status == .recruiting || $0.status == .closed }
    return CrewLeaderScheduleSummary(
      tabCounts: tabCounts,
      statusCounts: statusCounts,
      operatingCount: operating.count,
      closingSoon: operating
        .filter { $0.status == .recruiting }
        .min { ($0.recruitEndAt ?? .distantFuture) < ($1.recruitEndAt ?? .distantFuture) }
    )
  }

  func fetchCrewMembers(scheduleId: Int, filter: CrewLeaderMatchFilterType?) async throws -> CrewLeaderScheduleMatches {
    throw SampleUnavailableError(function: "fetchCrewMembers")
  }
}
