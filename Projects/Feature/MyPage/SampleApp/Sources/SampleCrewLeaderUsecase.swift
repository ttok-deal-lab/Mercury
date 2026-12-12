//
//  SampleCrewLeaderUsecase.swift
//  MyPageSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 내 크루장 신청 상태. status 가 nil 이면 미신청(서버 404)이다.
struct SampleCrewLeaderUsecase: CrewLeaderUsecasable {
  var status: CrewLeaderStatusType?

  func fetchMyCrewLeaderInfo() async throws -> CrewLeaderInfo? {
    guard let status else { return nil }
    return CrewLeaderInfo(
      userId: 1,
      name: "봉천임장왕",
      introduction: nil,
      status: status,
      statusReason: status == .rejected ? "활동 지역을 확인할 수 없어요." : nil,
      averageRating: nil,
      reviewCount: nil,
      snsLinks: [],
      activityRegion: nil,
      certifications: nil,
      contact: nil,
      investmentAssets: nil,
      investmentYears: nil
    )
  }

  func applyCrewLeader(_ request: CrewLeaderApplyRequest) async throws -> CrewLeaderInfo {
    throw SampleUnavailableError(function: "applyCrewLeader")
  }

  func updateCrewLeader(_ request: CrewLeaderUpdateRequest) async throws -> CrewLeaderInfo {
    throw SampleUnavailableError(function: "updateCrewLeader")
  }

  func fetchCrewLeader(userId: Int) async throws -> CrewLeaderInfo {
    throw SampleUnavailableError(function: "fetchCrewLeader")
  }

  func fetchLeaderSchedules(leaderUserId: Int, tab: CrewLeaderProfileTabType, cursor: Int?) async throws -> CrewCursorPage<CrewSchedule> {
    throw SampleUnavailableError(function: "fetchLeaderSchedules")
  }
}
