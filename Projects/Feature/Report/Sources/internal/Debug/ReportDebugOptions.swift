//
//  ReportDebugOptions.swift
//  Report
//
//  Created by 최수훈 on 11/2/26.
//

#if DEBUG
import Foundation

/// 서버 API 가 아직 없는 화면 상태를 DEBUG 빌드에서 켜 보는 스위치. 서버 이슈가 반영되면 항목을 지운다.
@Observable
final class ReportDebugOptions {
  static let shared = ReportDebugOptions()

  /// 카드 크루장 이름 · 평점 (#325)
  var showsLeaderSummary = false
  /// 모집예정 크루 (#320). 모집예정 칩을 켰을 때만 목록 앞에 붙는다.
  var showsUpcomingCrews = false
  /// 검색 전체 건수. nil 이면 서버처럼 건수 없음.
  var totalCount: Int?
  /// 크루장 센터 소개 템플릿 개수 (#326)
  var templateCount: Int?
  /// 크루장 센터 이번 달 정산 예정 금액 (#332)
  var expectedSettlement: Int?

  private init() { }
}
#endif
