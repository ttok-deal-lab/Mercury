import Foundation

import Domain

/// 샘플 앱용 지역 목록 스텁
struct SampleAuctionSearchFilterUsecase: AuctionSearchFilterUsecasable {
  func fetchAuctionSearchFilters() async throws -> AuctionSearchFilter {
    // 지역 시트(A4) 와이어프레임과 같은 목록. 시·도 전체는 서버처럼 코드 UNKNOWN, 이름 '전체'.
    let seoul = Region(code: "11", displayName: "서울특별시", districts: [
      District(code: "UNKNOWN", displayName: "전체"),
      District(code: "11680", displayName: "강남구"),
      District(code: "11740", displayName: "강동구"),
      District(code: "11305", displayName: "강북구"),
      District(code: "11500", displayName: "강서구"),
      District(code: "11620", displayName: "관악구"),
      District(code: "11215", displayName: "광진구"),
      District(code: "11590", displayName: "동작구")
    ])
    let others = [("26", "부산광역시"), ("27", "대구광역시"), ("28", "인천광역시"), ("29", "광주광역시"), ("30", "대전광역시"), ("41", "경기도")].map { code, name in
      Region(code: code, displayName: name, districts: [District(code: "UNKNOWN", displayName: "전체")])
    }
    return AuctionSearchFilter(regions: [seoul] + others, buildingTypes: [], auctionFailOptions: [], verificationOptions: [], searchOptions: [])
  }
}
