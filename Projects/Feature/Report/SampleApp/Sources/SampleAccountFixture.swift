//
//  SampleAccountFixture.swift
//  ReportSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 포인트 내역(D0-2), 보고서 구매 내역(C8-2) 샘플. 와이어프레임 v10 의 날짜와 문구를 그대로 쓴다 (2026년 달력).
/// 실행 인자: `-pointExpiring YES` 곧 소멸 안내, `-pointEmpty YES` 내역 없음, `-purchaseEmpty YES` 구매 없음, `-pointBalance <정수>` 보유 포인트
enum SampleAccountFixture {
  private static let calendar: Calendar = {
    var calendar = Calendar(identifier: .gregorian)
    calendar.timeZone = TimeZone(identifier: "Asia/Seoul") ?? .current
    return calendar
  }()

  static let pageSize = 10

  private static func date(_ year: Int, _ month: Int, _ day: Int, hour: Int = 10) -> Date {
    calendar.date(from: DateComponents(year: year, month: month, day: day, hour: hour)) ?? Date()
  }

  private static func flag(_ key: String) -> Bool {
    UserDefaults.standard.bool(forKey: key)
  }

  // MARK: - 포인트

  /// 실행 인자 `-pointBalance <정수>` 로 보유 포인트를 바꿀 수 있다 (결제 흐름의 '포인트로 전액' 샘플용). 없으면 1,000P
  static var balance: CrewPointBalance {
    let defaults = UserDefaults.standard
    let amount: Int? = defaults.object(forKey: "pointBalance") == nil ? nil : defaults.integer(forKey: "pointBalance")
    guard flag("pointExpiring") else {
      return CrewPointBalance(balance: amount ?? 1_000, expiringSoonAmount: 0, expiringSoonAt: nil)
    }
    return CrewPointBalance(balance: amount ?? 3_000, expiringSoonAmount: 1_000, expiringSoonAt: date(2026, 12, 20))
  }

  /// 적립으로 찾으면 돌려받은 포인트도 함께 준다 (서버와 같게).
  static func pointEntries(type: CrewPointEntryType?) -> [CrewPointEntry] {
    guard !flag("pointEmpty") else { return [] }
    switch type {
    case nil: return allPointEntries
    case .earn?, .return?: return allPointEntries.filter { $0.type == .earn || $0.type == .return }
    case .use?: return allPointEntries.filter { $0.type == .use }
    case .expire?: return allPointEntries.filter { $0.type == .expire }
    }
  }

  private static let allPointEntries: [CrewPointEntry] = {
    var entries: [CrewPointEntry] = [
      entry(1_000, .use, 1_000, "참가비 결제에 사용", "봉천동 아파트 3곳 같이 임장해요", date(2026, 10, 19)),
      entry(999, .return, 1_000, "미성사로 돌려받음", "상도동 빌라 임장", date(2026, 10, 12), expires: date(2027, 10, 12)),
      entry(998, .use, 1_000, "참가비 결제에 사용", "상도동 빌라 임장", date(2026, 10, 5)),
      entry(997, .earn, 2_000, "보고서 제출 리워드", "신림 소형 아파트와 빌라 임장", date(2026, 9, 30), expires: date(2027, 9, 30))
    ]
    // 커서 페이지를 확인할 수 있게 지난 내역을 더 둔다 (한 페이지 10개).
    for index in 0..<18 {
      let id = 996 - index
      let day = date(2026, 9, 28 - index)
      if index.isMultiple(of: 3) {
        entries.append(entry(id, .expire, 500, "기간이 지나 소멸", nil, day))
      } else if index.isMultiple(of: 2) {
        entries.append(entry(id, .earn, 2_000, "보고서 제출 리워드", "흑석동 재개발 구역 임장 \(index)", day, expires: date(2027, 9, 28 - index)))
      } else {
        entries.append(entry(id, .use, 1_500, "참가비 결제에 사용", "노량진 오피스텔 임장 \(index)", day))
      }
    }
    return entries
  }()

  private static func entry(
    _ id: Int,
    _ type: CrewPointEntryType,
    _ amount: Int,
    _ title: String,
    _ scheduleTitle: String?,
    _ createdAt: Date,
    expires: Date? = nil
  ) -> CrewPointEntry {
    CrewPointEntry(id: id, type: type, amount: amount, title: title, relatedScheduleTitle: scheduleTitle, createdAt: createdAt, expiresAt: expires)
  }

  // MARK: - 보고서 구매

  /// 결제 전 주문(READY)은 화면에서 걸러져야 한다.
  static var reportOrders: [CrewOrder] {
    guard !flag("purchaseEmpty") else { return [] }
    return [
      order(302, amount: 9_900, status: .paid, paidAt: date(2026, 10, 14),
            report: CrewOrderReport(reportId: 81, crewScheduleId: 102, title: "실거래가 3년 비교와 적정 입찰가", targetName: "봉천 두산아파트 104동", leaderName: "봉천임장왕", priceType: .member)),
      order(301, amount: 19_900, status: .ready, paidAt: nil,
            report: CrewOrderReport(reportId: 82, crewScheduleId: 103, title: "결제하지 않은 보고서", targetName: "상도 래미안", leaderName: "상도동부엉이", priceType: .list)),
      order(300, amount: 19_900, status: .paid, paidAt: date(2026, 9, 30),
            report: CrewOrderReport(reportId: 77, crewScheduleId: 98, title: "재개발 구역 권리 관계 정리", targetName: "신림 그린빌라", leaderName: "신림임장러", priceType: .list))
    ]
  }

  private static func order(_ id: Int, amount: Int, status: CrewOrderStatusType, paidAt: Date?, report: CrewOrderReport) -> CrewOrder {
    CrewOrder(
      id: id,
      orderNo: "R\(id)",
      productType: .reportPurchase,
      crewScheduleId: report.crewScheduleId,
      crewMatchId: nil,
      reportId: report.reportId,
      amount: amount,
      pointAmount: 0,
      cashAmount: amount,
      status: status,
      paidAt: paidAt,
      createdAt: paidAt,
      report: report
    )
  }

  // MARK: - 커서

  /// 샘플 커서는 다음 페이지의 시작 위치다.
  static func page<Item: Sendable>(_ items: [Item], cursor: Int?) -> CrewCursorPage<Item> {
    let start = min(cursor ?? 0, items.count)
    let end = min(start + pageSize, items.count)
    return CrewCursorPage(
      items: Array(items[start..<end]),
      hasNext: end < items.count,
      cursor: end < items.count ? end : nil,
      totalCount: cursor == nil ? items.count : nil
    )
  }
}
