//
//  ReportDebugFormatGalleryView.swift
//  Report
//
//  Created by 최수훈 on 12/4/26.
//

#if DEBUG
import SwiftUI

import UIComponent

/// '표기' 규칙 표의 예시를 CrewFormat 으로 찍어 본다.
struct ReportDebugFormatGalleryView: View {

  private typealias Fixture = ReportDebugGalleryFixture

  private var rows: [(caption: String, value: String)] {
    let now = Fixture.now
    let meetingStart = Fixture.date(2026, 10, 25, 10, 0)
    let meetingEnd = Fixture.date(2026, 10, 25, 13, 0)
    let recruitStart = Fixture.date(2026, 10, 12, 0, 0)
    let recruitEnd = Fixture.date(2026, 10, 23, 0, 0)
    return [
      ("금액", CrewFormat.fee(30_000)),
      ("금액 0원", CrewFormat.fee(0)),
      ("날짜 (목록)", CrewFormat.listDateTime(meetingStart)),
      ("날짜 (상세, 입력)", CrewFormat.detailDateTime(meetingStart)),
      ("임장일", CrewFormat.meetingPeriod(start: meetingStart, end: meetingEnd)),
      ("기간 (24:00 마감)", CrewFormat.recruitPeriod(start: recruitStart, end: recruitEnd)),
      ("기간 (23:00 마감)", CrewFormat.recruitPeriod(start: recruitStart, end: Fixture.date(2026, 10, 22, 23, 0))),
      ("모집 마감", CrewFormat.deadline(recruitEnd)),
      ("시간 범위", "\(CrewFormat.time(meetingStart))~\(CrewFormat.time(meetingEnd))"),
      ("지난 시각: 방금", CrewFormat.relativeTime(now.addingTimeInterval(-30), now: now)),
      ("지난 시각: n분 전", CrewFormat.relativeTime(now.addingTimeInterval(-120), now: now)),
      ("지난 시각: n시간 전", CrewFormat.relativeTime(now.addingTimeInterval(-3 * 3600), now: now)),
      ("지난 시각: 어제", CrewFormat.relativeTime(Fixture.date(2026, 10, 18, 20, 0), now: now)),
      ("지난 시각: MM.DD", CrewFormat.relativeTime(Fixture.date(2026, 10, 12, 9, 0), now: now)),
      ("카운트다운: 오픈", CrewCountdownType.open(days: CrewFormat.daysUntil(Fixture.date(2026, 10, 21), now: now)).title(now: now)),
      ("카운트다운: 마감 (10.22 24:00)", CrewCountdownType.deadline(days: CrewFormat.daysUntilDeadline(recruitEnd, now: now)).title(now: now)),
      ("카운트다운: 임장 당일", CrewCountdownType.meeting(days: CrewFormat.daysUntil(now, now: now)).title(now: now)),
      ("결제 남은 시간", CrewFormat.remainingTime(until: now.addingTimeInterval(29 * 60 + 41), now: now)),
      ("물건 매각까지", CrewFormat.dDay(11)),
      ("인원", "\(CrewFormat.crewMember(current: 4, capacity: 10))   \(CrewFormat.remainingToSuccess(1))"),
      ("모집 현황", CrewFormat.seat(current: 8, capacity: 10)),
      ("모집예정 정원", CrewFormat.capacity(10)),
      ("완료된 임장", CrewFormat.participated(7)),
      ("물건 수", CrewFormat.propertyCount(3, hasTargetNote: false)),
      ("물건 없는 크루", CrewFormat.propertyCount(0, hasTargetNote: true)),
      ("환불", CrewFormat.refund(amount: 15_000, rate: 50)),
      ("환불 (포인트 포함)", CrewFormat.refund(amount: 29_000, point: 1_000)),
      ("포인트", "\(CrewFormat.point(1_000))   \(CrewFormat.signedPoint(2_000))   \(CrewFormat.signedPoint(-1_000))"),
      ("평점", CrewFormat.rating(4.8))
    ]
  }

  var body: some View {
    VStack(alignment: .leading, spacing: 12) {
      ForEach(rows, id: \.caption) { row in
        ReportDebugGalleryRowView(caption: row.caption) {
          Text(row.value)
            .fonts(.bodyMediumMedium)
            .foregroundStyle(Asset.Colors.neutral.color)
        }
      }
    }
  }
}
#endif
