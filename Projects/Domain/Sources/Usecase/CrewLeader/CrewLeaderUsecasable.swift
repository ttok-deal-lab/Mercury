//
//  CrewLeaderUsecasable.swift
//  Domain
//
//  Created by 최수훈 on 10/10/26.
//

import Foundation

public protocol CrewLeaderUsecasable {
  /// 내 크루장 정보. 신청 이력이 없으면 nil.
  func fetchMyCrewLeaderInfo() async throws -> CrewLeaderInfo?
  /// 크루장 신청 · 재신청 (multipart, API 5판). 이미 신청·활동 중이면 CrewServerError(statusCode 409),
  /// 파일이 크면 fileTooLarge, PDF 가 아니면 fileNotPDF, 이미지가 아니면 fileNotImage.
  func applyCrewLeader(_ request: CrewLeaderApplyRequest) async throws -> CrewLeaderInfo
  /// 크루장 프로필 수정 (D7, multipart). 실패 코드는 신청과 같다.
  func updateCrewLeader(_ request: CrewLeaderUpdateRequest) async throws -> CrewLeaderInfo
  /// 크루장 공개 프로필 (B2)
  func fetchCrewLeader(userId: Int) async throws -> CrewLeaderInfo
  /// 크루장 프로필의 크루 목록: 모집중 또는 완료된 임장
  func fetchLeaderSchedules(leaderUserId: Int, tab: CrewLeaderProfileTabType, cursor: Int?) async throws -> CrewCursorPage<CrewSchedule>
}
