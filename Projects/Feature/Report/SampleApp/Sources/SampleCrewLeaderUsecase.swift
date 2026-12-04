import Foundation

import Domain

/// 샘플 앱용 스텁. 승인된 크루장으로 응답해 배너의 크루장 상태를 바로 볼 수 있게 한다.
struct SampleCrewLeaderUsecase: CrewLeaderUsecasable {
  func fetchMyCrewLeaderInfo() async throws -> CrewLeaderInfo? {
    // 배너는 승인 상태로 보이고, 신청 내용(D2-1)은 와이어프레임의 값으로 채운다.
    CrewLeaderInfo(
      userId: 0,
      name: "봉천임장왕",
      introduction: "관악구, 동작구에서 7년째 실거주와 투자를 함께 하고 있는 봉천임장왕입니다. 매달 2회 경매 물건을 같이 보고 시세와 상권을 정리해 드려요.",
      status: .active,
      statusReason: nil,
      averageRating: 4.8,
      reviewCount: 12,
      snsLinks: ["https://blog.naver.com/bongcheon"],
      activityRegion: "서울 관악구, 서울 동작구",
      certifications: nil,
      contact: "010-1234-5678",
      investmentAssets: nil,
      investmentYears: 7,
      links: [
        CrewSnsLink(name: "블로그", url: "https://blog.naver.com/bongcheon"),
        CrewSnsLink(name: "유튜브", url: "https://youtube.com/@bongcheon")
      ],
      crewCount: 8,
      portfolioFileName: "포트폴리오.pdf",
      appliedAt: SampleCrewFixture.day(-3, hour: 10)
    )
  }
  
  func applyCrewLeader(_ request: CrewLeaderApplyRequest) async throws -> CrewLeaderInfo {
    try await Task.sleep(for: .milliseconds(300))
    return CrewLeaderInfo(
      userId: 0,
      name: request.leaderName,
      introduction: request.introduction,
      status: .pending,
      statusReason: nil,
      averageRating: nil,
      reviewCount: nil,
      snsLinks: request.snsLinks.map(\.url),
      activityRegion: request.activityRegions.joined(separator: ", "),
      certifications: request.certifications,
      contact: request.contact,
      investmentAssets: nil,
      investmentYears: request.investmentYears,
      links: request.snsLinks
    )
  }
  
  func updateCrewLeader(_ request: CrewLeaderUpdateRequest) async throws -> CrewLeaderInfo {
    try await Task.sleep(for: .milliseconds(300))
    return CrewLeaderInfo(
      userId: 0,
      name: request.leaderName,
      introduction: nil,
      status: .active,
      statusReason: nil,
      averageRating: 4.8,
      reviewCount: 12,
      snsLinks: request.snsLinks.map(\.url),
      activityRegion: request.activityRegions.joined(separator: ", "),
      certifications: request.certifications,
      contact: request.contact,
      investmentAssets: nil,
      investmentYears: request.investmentYears,
      links: request.snsLinks
    )
  }
  
  /// 와이어프레임 B2 의 크루장. 어떤 크루장을 열어도 같은 내용에 이름만 맞춰 돌려준다.
  func fetchCrewLeader(userId: Int) async throws -> CrewLeaderInfo {
    let summary = SampleCrewFixture.publicSchedules.compactMap(\.leader).first { $0.crewLeaderUserId == userId }
    return CrewLeaderInfo(
      userId: userId,
      name: summary?.leaderName ?? "봉천임장왕",
      introduction: "관악구, 동작구에서 7년째 실거주와 투자를 함께 하고 있는 봉천임장왕입니다. 매달 2회 경매 물건을 같이 보고 시세와 상권을 정리해 드려요.",
      status: .active,
      statusReason: nil,
      averageRating: summary?.averageRating ?? 4.8,
      reviewCount: summary?.reviewCount ?? 12,
      snsLinks: ["https://blog.example.com/bongcheon", "https://www.youtube.com/@bongcheon"],
      activityRegion: "관악구, 동작구",
      certifications: nil,
      contact: nil,
      investmentAssets: nil,
      investmentYears: 7,
      links: [
        CrewSnsLink(name: "블로그", url: "https://blog.example.com/bongcheon"),
        CrewSnsLink(name: "유튜브", url: "https://www.youtube.com/@bongcheon")
      ],
      profileImageURL: nil,
      crewCount: summary?.crewCount ?? 8
    )
  }
  
  func fetchLeaderSchedules(
    leaderUserId: Int,
    tab: CrewLeaderProfileTabType,
    cursor: Int?
  ) async throws -> CrewCursorPage<CrewSchedule> {
    let schedules = SampleCrewFixture.publicSchedules.filter { schedule in
      guard schedule.crewLeaderUserId == leaderUserId else { return false }
      switch tab {
      case .recruiting: return schedule.status == .recruiting
      case .completed: return schedule.status == .completed
      }
    }
    return CrewCursorPage(items: schedules, hasNext: false, cursor: nil, totalCount: schedules.count)
  }
}
