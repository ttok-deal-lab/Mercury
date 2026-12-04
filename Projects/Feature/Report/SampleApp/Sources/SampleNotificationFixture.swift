//
//  SampleNotificationFixture.swift
//  ReportSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 알림(C10) 샘플. 위 8건은 와이어프레임 v10 그대로, 아래는 link 이동을 확인하려고 더한 종류다.
/// link 의 크루 id 는 샘플 상세가 있는 것(102 모집중, 9005 참가 확정, 9010 내가 만든 크루)을 쓴다.
/// 실행 인자 `-notificationEmpty YES` 면 알림이 없다.
enum SampleNotificationFixture {
  private static let calendar: Calendar = {
    var calendar = Calendar(identifier: .gregorian)
    calendar.timeZone = TimeZone(identifier: "Asia/Seoul") ?? .current
    return calendar
  }()

  private static func date(_ month: Int, _ day: Int) -> Date {
    calendar.date(from: DateComponents(year: 2026, month: month, day: day, hour: 9)) ?? Date()
  }

  static var notifications: [UserNotification] {
    guard !UserDefaults.standard.bool(forKey: "notificationEmpty") else { return [] }
    let now = Date()
    return [
      item(1, .crewMatchConfirmed, "참가가 확정됐어요", "봉천동 아파트 3곳 같이 임장해요", "/crews/102", read: false, now.addingTimeInterval(-10)),
      item(2, .crewNoticePosted, "크루장 공지가 등록됐어요", "모임 장소가 봉천역 3번 출구에서 2번 출구 앞으로 바뀌었어요.", "/crews/9005/notices", read: false, now.addingTimeInterval(-3_600)),
      item(3, .crewRecruitClosed, "크루가 성사됐어요", "봉천역 소형 아파트 퇴근길 임장", "/crews/9005", read: true, date(10, 16)),
      item(4, .crewLeaderReportUploaded, "크루장 보고서가 등록됐어요", "크루원 할인가 9,900원", "/crews/102/reports/81", read: true, date(10, 13)),
      item(5, .crewRecruitFailed, "미성사로 크루가 취소됐어요", "상도동 빌라 임장\u{00A0}\u{00A0}\u{00A0}29,000원과 1,000P 환불", "/my-crews/cancelled", read: true, date(10, 12)),
      item(6, .crewMeetingReminder, "내일 10:00 임장이에요", "봉천역 2번 출구 앞에서 만나요.", "/crews/9005", read: true, date(10, 10)),
      item(7, .crewScheduleCancelledByOperator, "운영 사정으로 크루가 취소됐어요", "흑석 재개발 구역 임장\u{00A0}\u{00A0}\u{00A0}25,000원(100%) 환불", "/my-crews/cancelled", read: true, date(9, 30)),
      item(8, .crewRewardGranted, "리워드 2,000P가 적립됐어요", "신림 소형 아파트와 빌라 임장", "/points", read: true, date(9, 30)),
      item(9, .crewLeaderApproved, "크루장 신청이 승인됐어요", "이제 크루를 만들 수 있어요.", "/crew-leaders/me", read: true, date(9, 20)),
      item(10, .crewMatchApplied, "크루원이 참가를 확정했어요", "봉천동 아파트 3곳 같이 임장해요\u{00A0}\u{00A0}\u{00A0}크루원 5/10명", "/crew-leader/crews/9601", read: true, date(9, 18)),
      item(11, .crewComment, "새 댓글이 달렸어요", "봉천역 소형 아파트 퇴근길 임장", "/crews/9010/comments", read: true, date(9, 15)),
      item(12, .favoriteSales, "관심 매물의 매각기일이 다가와요", "봉천 두산아파트 104동\u{00A0}\u{00A0}\u{00A0}매각 10.30(금)", nil, read: true, date(9, 12)),
      item(13, .pointExpiring, "포인트가 곧 소멸돼요", "1,000P가 12.01(화)에 소멸돼요.", "/points", read: true, date(9, 10)),
      item(14, .crewLeaderRejected, "크루장 신청이 반려됐어요", "활동 지역을 확인할 수 없어요.", "/crew-leaders/me", read: true, date(9, 5))
    ]
  }

  private static func item(
    _ id: Int,
    _ type: UserNotificationType,
    _ title: String,
    _ description: String?,
    _ link: String?,
    read: Bool,
    _ createdAt: Date
  ) -> UserNotification {
    UserNotification(id: id, type: type, title: title, description: description, link: link, isRead: read, createdAt: createdAt)
  }
}
