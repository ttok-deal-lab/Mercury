//
//  CrewOperationUsecasable.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 크루장의 크루 만들기와 운영. 활동 중 크루장이 아니면 404, 내 크루가 아니면 403 으로 실패한다.
/// 같은 날 시간이 겹치는 내 크루가 있으면 만들기, 수정이 409 로 실패한다 (CrewServerError.statusCode).
public protocol CrewOperationUsecasable {
  /// 찜한 물건(1~10개, 방문 순서)으로 모집 글 입력값을 제안받는다.
  func prefill(propertyIds: [Int]) async throws -> CrewSchedulePrefill
  /// 작성 중(DRAFT) 크루를 만든다 (임시저장).
  func createSchedule(_ draft: CrewScheduleDraft) async throws -> CrewSchedule
  /// 모집 글 수정. 대상 물건은 setProperties 로 따로 바꾼다.
  func updateSchedule(scheduleId: Int, draft: CrewScheduleDraft, scope: CrewScheduleEditScopeType) async throws -> CrewSchedule
  /// 대상 물건 전체 교체 (작성 중, 모집예정만. 0~10개, 방문 순서)
  func setProperties(scheduleId: Int, propertyIds: [Int]) async throws -> CrewSchedule
  /// 모집 시작(게시). 모집 시작 예약이 뒤면 모집예정이 된다.
  func publish(scheduleId: Int) async throws -> CrewSchedule
  /// 작성 중 크루 삭제
  func deleteSchedule(scheduleId: Int) async throws
  /// 크루 취소 (모집예정, 모집 중, 성사). 참가자는 전액 환불된다.
  func cancelSchedule(scheduleId: Int, reason: String?) async throws
  /// 임장 완료 처리 (성사 크루, 임장 시작 뒤)
  func completeSchedule(scheduleId: Int) async throws
  /// 내가 만든 크루. 칩이 없으면 삭제를 뺀 전부
  func fetchMySchedules(tab: CrewLeaderScheduleTabType?, cursor: Int?) async throws -> CrewCursorPage<CrewSchedule>
  func fetchSummary() async throws -> CrewLeaderScheduleSummary
  /// 크루원 목록 (신청순). 필터가 없으면 전체
  func fetchCrewMembers(scheduleId: Int, filter: CrewLeaderMatchFilterType?) async throws -> CrewLeaderScheduleMatches
}
