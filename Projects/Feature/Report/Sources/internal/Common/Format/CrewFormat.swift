//
//  CrewFormat.swift
//  Report
//
//  Created by 최수훈 on 12/4/26.
//

import Foundation

import Domain
import UIComponent

/// v10 '상태, 표기, 문구 규칙' 보드의 표기 형식. 화면마다 따로 포맷하지 않고 여기를 거친다.
enum CrewFormat {
  /// 임장은 한국에서 모이므로 기기 시간대와 상관없이 한국 시간으로 보여준다.
  static let calendar: Calendar = {
    var calendar = Calendar(identifier: .gregorian)
    calendar.timeZone = TimeZone(identifier: "Asia/Seoul") ?? .current
    calendar.firstWeekday = 1
    return calendar
  }()

  /// 요일은 문자열(L10n)과 같은 언어로 나와야 해서 기기의 첫 번째 선호 언어를 따른다.
  /// 메인 번들 기준으로 잡으면 번들에 그 언어가 없을 때 문자열은 한국어인데 요일만 영어가 된다.
  static let locale = Locale(identifier: Locale.preferredLanguages.first ?? "ko_KR")

  private static let decimalFormatter: NumberFormatter = {
    let formatter = NumberFormatter()
    formatter.numberStyle = .decimal
    formatter.locale = Locale(identifier: "ko_KR")
    return formatter
  }()

  private static let listDateTimeFormatter = formatter("MM.dd(E) HH:mm")
  private static let detailDateTimeFormatter = formatter("yyyy.MM.dd(E) HH:mm")
  private static let detailDateFormatter = formatter("yyyy.MM.dd(E)")
  private static let shortDateFormatter = formatter("MM.dd(E)")
  private static let monthDayFormatter = formatter("MM.dd")
  private static let fullDateFormatter = formatter("yyyy.MM.dd")
  private static let timeFormatter = formatter("HH:mm")

  // MARK: - 금액, 포인트

  /// 참가비. 예) 30,000원, 0 은 무료
  static func fee(_ amount: Int) -> String {
    amount > 0 ? won(amount) : L10n.reportCrewListFree
  }

  /// 예) 30,000원
  static func won(_ amount: Int) -> String {
    L10n.commonWon(decimal(amount))
  }

  /// 예) 1,000P
  static func point(_ amount: Int) -> String {
    L10n.crewFormatPoint(decimal(amount))
  }

  /// 내역의 증감. 예) +2,000P, -1,000P
  static func signedPoint(_ amount: Int) -> String {
    (amount < 0 ? "-" : "+") + point(abs(amount))
  }

  /// 예) 15,000원(50%)
  static func refund(amount: Int, rate: Int) -> String {
    L10n.crewFormatRefundRate(won(amount), rate)
  }

  /// 포인트를 함께 돌려받을 때는 비율을 뺀다. 예) 29,000원과 1,000P
  static func refund(amount: Int, point: Int) -> String {
    L10n.crewFormatRefundWithPoint(won(amount), self.point(point))
  }

  static func decimal(_ value: Int) -> String {
    decimalFormatter.string(from: NSNumber(value: value)) ?? "\(value)"
  }

  // MARK: - 날짜, 시간

  /// 목록. 예) 10.25(일) 10:00
  static func listDateTime(_ date: Date) -> String {
    listDateTimeFormatter.string(from: date)
  }

  /// 상세, 입력. 예) 2026.10.25(일) 10:00
  static func detailDateTime(_ date: Date) -> String {
    detailDateTimeFormatter.string(from: date)
  }

  /// 예) 2026.10.25(일)
  static func detailDate(_ date: Date) -> String {
    detailDateFormatter.string(from: date)
  }

  /// 예) 10.14(수)
  static func shortDate(_ date: Date) -> String {
    shortDateFormatter.string(from: date)
  }

  /// 예) 10.12
  static func monthDay(_ date: Date) -> String {
    monthDayFormatter.string(from: date)
  }

  /// 예) 2027.10.12
  static func fullDate(_ date: Date) -> String {
    fullDateFormatter.string(from: date)
  }

  /// 예) 10:00
  static func time(_ date: Date) -> String {
    timeFormatter.string(from: date)
  }

  /// 임장일. 예) 2026.10.25(일) 10:00~13:00, 끝 시각을 모르면 시작만
  static func meetingPeriod(start: Date, end: Date?) -> String {
    guard let end else { return detailDateTime(start) }
    return "\(detailDateTime(start))~\(time(end))"
  }

  /// 모집 마감. 예) 2026.10.22(목) 24:00
  static func deadline(_ date: Date) -> String {
    let parts = deadlineParts(date)
    return "\(detailDate(parts.day)) \(parts.time)"
  }

  /// 모집 기간. 예) 2026.10.12(월)~10.22(목) 24:00. 같은 해면 끝의 연도를 뺀다.
  static func recruitPeriod(start: Date, end: Date) -> String {
    let parts = deadlineParts(end)
    let isSameYear = calendar.component(.year, from: start) == calendar.component(.year, from: parts.day)
    let endDay = isSameYear ? shortDate(parts.day) : detailDate(parts.day)
    return "\(detailDate(start))~\(endDay) \(parts.time)"
  }

  /// 지난 시각. 방금, n분 전, n시간 전, 어제, MM.DD
  static func relativeTime(_ date: Date, now: Date = Date()) -> String {
    let seconds = Int(now.timeIntervalSince(date))
    if seconds < 60 {
      return L10n.crewFormatJustNow
    }
    if seconds < 3600 {
      return L10n.crewFormatMinutesAgo(seconds / 60)
    }
    let today = calendar.startOfDay(for: now)
    if date >= today {
      return L10n.crewFormatHoursAgo(seconds / 3600)
    }
    if let yesterday = calendar.date(byAdding: .day, value: -1, to: today), date >= yesterday {
      return L10n.crewFormatYesterday
    }
    return monthDay(date)
  }

  // MARK: - 카운트다운

  /// 오늘부터 그 날까지 남은 날 수 (한국 날짜 기준). 지났으면 0
  static func daysUntil(_ date: Date, now: Date = Date()) -> Int {
    let days = calendar.dateComponents([.day], from: calendar.startOfDay(for: now), to: calendar.startOfDay(for: date)).day ?? 0
    return max(days, 0)
  }

  /// 모집 마감까지 남은 날 수. 24:00 마감은 다음 날 00:00 으로 저장되므로 그 전날로 센다.
  static func daysUntilDeadline(_ date: Date, now: Date = Date()) -> Int {
    daysUntil(deadlineParts(date).day, now: now)
  }

  /// D-n 의 n 자리. 당일은 D-day
  static func dDayValue(_ days: Int) -> String {
    days == 0 ? "day" : "\(days)"
  }

  /// 예) D-11, D-day
  static func dDay(_ days: Int) -> String {
    "D-" + dDayValue(days)
  }

  /// 결제 남은 시간. 예) 29:41 남음
  static func remainingTime(until dueAt: Date, now: Date = Date()) -> String {
    let seconds = max(Int(dueAt.timeIntervalSince(now).rounded(.up)), 0)
    return L10n.crewCountdownPayment(String(format: "%02d:%02d", seconds / 60, seconds % 60))
  }

  // MARK: - 인원, 물건

  /// 예) 4/10명
  static func seat(current: Int, capacity: Int) -> String {
    L10n.reportCrewListSeat(current, capacity)
  }

  /// 예) 크루원 4/10명
  static func crewMember(current: Int, capacity: Int) -> String {
    L10n.crewFormatCrewMember(current, capacity)
  }

  /// 모집예정은 정원만 보여준다. 예) 정원 10명
  static func capacity(_ capacity: Int) -> String {
    L10n.reportCrewListCapacity(capacity)
  }

  /// 예) 성사까지 1명
  static func remainingToSuccess(_ count: Int) -> String {
    L10n.reportLeaderCenterSuccessRemaining(count)
  }

  /// 완료된 임장. 예) 7명 참여
  static func participated(_ count: Int) -> String {
    L10n.crewFormatParticipated(count)
  }

  /// 예) 물건 3곳. 경매 물건 없이 글로만 적은 크루는 '직접 입력'
  static func propertyCount(_ count: Int, hasTargetNote: Bool) -> String {
    count == 0 && hasTargetNote ? L10n.crewCardDirectInput : L10n.reportCrewListPropertyCount(count)
  }

  /// 예) ★ 4.8
  static func rating(_ value: Double) -> String {
    L10n.reportCrewListRating(String(format: "%.1f", value))
  }

  /// 예) 5명
  static func people(_ count: Int) -> String {
    L10n.crewFormatPeople(count)
  }

  // MARK: - 대상 물건

  /// 건물 이름이 없는 물건은 주소로 부른다.
  static func propertyName(_ property: CrewProperty) -> String {
    guard let buildingName = property.buildingName, !buildingName.isEmpty else { return property.address }
    return buildingName
  }

  /// 예) 유찰 1회. 한 번도 유찰되지 않았으면 신건
  static func failBid(_ count: Int) -> String {
    count > 0 ? L10n.commonFailedBidCount(count) : L10n.crewDetailNewSale
  }

  /// 매각기일까지 남은 날. 예) D-11, D-day, 지났으면 D+3
  static func saleDDay(_ date: Date, now: Date = Date()) -> String {
    let days = calendar.dateComponents([.day], from: calendar.startOfDay(for: now), to: calendar.startOfDay(for: date)).day ?? 0
    return days >= 0 ? dDay(days) : "D+\(-days)"
  }

  // MARK: - 소개 템플릿

  /// 예) 10.12(월) 수정
  static func templateUpdated(_ template: CrewIntroTemplate) -> String? {
    template.updatedAt.map { L10n.crewTemplateUpdated(shortDate($0)) }
  }

  /// 예) 크루 6개에 사용. 쓴 크루가 없으면 nil
  static func templateUsage(_ template: CrewIntroTemplate) -> String? {
    template.usedCrewCount > 0 ? L10n.crewTemplateUsed(template.usedCrewCount) : nil
  }

  // MARK: - 지역

  /// 시·도 이름을 약칭으로 줄인다. 예) 서울특별시 → 서울, 충청북도 → 충북
  static func shortProvinceName(_ name: String) -> String {
    let doAbbreviations = [
      "충청북도": "충북", "충청남도": "충남",
      "전라북도": "전북", "전북특별자치도": "전북", "전라남도": "전남",
      "경상북도": "경북", "경상남도": "경남"
    ]
    if let abbreviation = doAbbreviations[name] {
      return abbreviation
    }
    for suffix in ["특별자치시", "특별자치도", "특별시", "광역시", "도"] where name.hasSuffix(suffix) && name.count > suffix.count {
      return String(name.dropLast(suffix.count))
    }
    return name
  }

  // MARK: - private method

  private static func formatter(_ format: String) -> DateFormatter {
    let formatter = DateFormatter()
    formatter.calendar = calendar
    formatter.timeZone = calendar.timeZone
    formatter.locale = locale
    formatter.dateFormat = format
    return formatter
  }

  /// '그날 끝'을 뜻하는 마감 일시를 표시용 날짜와 시각으로 나눈다. 00:00 은 전날 24:00 으로 읽는다.
  private static func deadlineParts(_ date: Date) -> (day: Date, time: String) {
    let components = calendar.dateComponents([.hour, .minute, .second], from: date)
    if components.hour == 0, components.minute == 0, components.second == 0,
       let previousDay = calendar.date(byAdding: .day, value: -1, to: date) {
      return (previousDay, "24:00")
    }
    return (date, time(date))
  }
}
