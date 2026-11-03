import Foundation

import Domain

/// 샘플 앱용 스텁. 승인된 크루장으로 응답해 배너의 크루장 상태를 바로 볼 수 있게 한다.
struct SampleCrewLeaderUsecase: CrewLeaderUsecasable {
  func fetchMyCrewLeaderInfo() async throws -> CrewLeaderInfo? {
    CrewLeaderInfo(
      userId: 0,
      name: "봉천임장왕",
      introduction: nil,
      status: .active,
      statusReason: nil,
      averageRating: 4.8,
      reviewCount: 12,
      snsLinks: [],
      activityRegion: nil,
      certifications: nil,
      contact: nil,
      investmentAssets: nil,
      investmentYears: nil
    )
  }
  
  func applyCrewLeader(_ request: CrewLeaderApplyRequest) async throws -> CrewLeaderInfo {
    try await Task.sleep(for: .milliseconds(300))
    return CrewLeaderInfo(
      userId: 0,
      name: "샘플 크루장",
      introduction: request.introduction,
      status: .pending,
      statusReason: nil,
      averageRating: nil,
      reviewCount: nil,
      snsLinks: request.snsLinks,
      activityRegion: nil,
      certifications: nil,
      contact: request.contact,
      investmentAssets: nil,
      investmentYears: request.investmentYears
    )
  }
}
