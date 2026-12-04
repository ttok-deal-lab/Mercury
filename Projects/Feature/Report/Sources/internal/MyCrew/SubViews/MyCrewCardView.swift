//
//  MyCrewCardView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import UIComponent

/// 내 크루 카드: 크루 카드 위쪽(라벨, 참가비, 제목, 일시와 지역) + 상태 줄 + 버튼 36
struct MyCrewCardView: View {

  let item: MyCrewCardItem
  let onTap: () -> Void
  let onAction: (CrewCardActionType) -> Void

  /// 크루원 보고서 첫 제출 리워드 (정책: 크루당 1회 2,000P)
  private static var reportRewardPoint: Int { 2_000 }

  var body: some View {
    VStack(alignment: .leading, spacing: .zero) {
      Button(action: onTap) {
        header()
          .contentShape(Rectangle())
      }
      .buttonStyle(.plain)

      if hasFooter {
        Rectangle()
          .fill(Asset.Colors.neutralWeak.color)
          .frame(height: 1)
          .padding(.top, 14)
          .padding(.bottom, 12)

        statusLines()

        if !item.actions.isEmpty {
          actionButtons()
            .padding(.top, statusLineCount > 0 ? 10 : 0)
        }
      }
    }
    .padding(16)
    .background(Asset.Colors.neutralWhite.color)
    .clipShape(RoundedRectangle(cornerRadius: 12))
    .overlay {
      RoundedRectangle(cornerRadius: 12)
        .stroke(Asset.Colors.neutralWeak.color, lineWidth: 1)
    }
  }

  // MARK: - private method

  private var schedule: CrewSchedule? { item.match.schedule }

  private var hasFooter: Bool {
    statusLineCount > 0 || !item.actions.isEmpty
  }

  private func header() -> some View {
    VStack(alignment: .leading, spacing: .zero) {
      HStack(alignment: .center, spacing: 4) {
        CrewStatusLabelView(title: item.status.title, tone: item.status.tone)

        if let countdown = item.countdown {
          CrewCountdownLabelView(countdown: countdown)
        }

        Spacer(minLength: 8)

        Text(CrewFormat.fee(item.match.cost))
          .fonts(.bodySmallBold)
          .foregroundStyle(Asset.Colors.neutral.color)
      }
      .padding(.bottom, 8)

      Text(schedule?.title ?? "")
        .fonts(.bodyLargeBold)
        .foregroundStyle(Asset.Colors.neutral.color)
        .lineLimit(1)
        .padding(.bottom, 4)

      infoLine()
    }
    .frame(maxWidth: .infinity, alignment: .leading)
  }

  /// 예) 10.29(목) 19:00   동작구 사당동   물건 2곳. 첫 항목만 한 단계 진하게, 기호 없이 간격으로 나눈다.
  private func infoLine() -> some View {
    HStack(spacing: 8) {
      if let meetingStartAt = schedule?.meetingStartAt {
        Text(CrewFormat.listDateTime(meetingStartAt))
          .fonts(.bodyMicroMedium)
          .foregroundStyle(Asset.Colors.neutral.color)
      }

      if let schedule {
        Text([schedule.city, schedule.district].filter { !$0.isEmpty }.joined(separator: " "))
          .fonts(.bodyMicroRegular)
          .foregroundStyle(Asset.Colors.neutralSubtler.color)

        Text(CrewFormat.propertyCount(schedule.propertyCount, hasTargetNote: schedule.targetNote?.isEmpty == false))
          .fonts(.bodyMicroRegular)
          .foregroundStyle(Asset.Colors.neutralSubtler.color)
      }
    }
    .lineLimit(1)
  }

  private var statusLineCount: Int {
    statusTexts.count
  }

  /// 상태 한 줄 (완료 카드는 두 줄까지). 색이 다른 줄은 따로 칠한다.
  private var statusTexts: [Text] {
    switch item.status {
    case .confirmed:
      guard let schedule else { return [] }
      return [crewMemberText(schedule)]
    case .success:
      guard let place = schedule?.meetingPlace, !place.isEmpty else { return [] }
      return [
        Text(L10n.crewDetailPlace + " ").foregroundStyle(Asset.Colors.neutralSubtler.color)
          + Text(place).foregroundStyle(Asset.Colors.neutral.color)
      ]
    case .completed:
      return completedTexts
    case .failed, .cancelled, .cancelledByMe, .paymentExpired:
      guard let refund = CrewRefundText.sentence(item.match.refund) else { return [] }
      return [Text(refund).foregroundStyle(Asset.Colors.neutralSubtler.color)]
    case .upcoming, .recruiting, .seatFull, .pendingPayment, .recruitClosed:
      return []
    }
  }

  /// 안 냈으면 적립 안내(critical)와 볼 수 있는 크루원 보고서 수, 냈으면 적립 완료
  private var completedTexts: [Text] {
    let reward = CrewFormat.point(Self.reportRewardPoint)
    let match = item.match
    guard !match.isReportSubmitted else {
      return match.isRewardGranted
        ? [Text(L10n.crewMycrewRewardDone(reward)).foregroundStyle(Asset.Colors.neutralSubtler.color)]
        : []
    }
    var texts = [Text(L10n.crewMycrewRewardPending(reward)).foregroundStyle(Asset.Colors.critical.color)]
    if match.memberReportCount > 0 {
      texts.append(Text(L10n.crewMycrewMemberReports("\(match.memberReportCount)")).foregroundStyle(Asset.Colors.neutralSubtler.color))
    }
    return texts
  }

  private func statusLines() -> some View {
    VStack(alignment: .leading, spacing: .zero) {
      ForEach(Array(statusTexts.enumerated()), id: \.offset) { _, text in
        text
          .fonts(.bodyMicroRegular)
          .fixedSize(horizontal: false, vertical: true)
      }
    }
  }

  /// 예) 크루원 5/10명, 값 부분만 primary
  private func crewMemberText(_ schedule: CrewSchedule) -> Text {
    let text = CrewFormat.crewMember(current: schedule.currentParticipants, capacity: schedule.maxParticipants)
    let value = CrewFormat.seat(current: schedule.currentParticipants, capacity: schedule.maxParticipants)
    guard let range = text.range(of: value) else {
      return Text(text).foregroundStyle(Asset.Colors.neutralSubtler.color)
    }
    return Text(text[..<range.lowerBound]).foregroundStyle(Asset.Colors.neutralSubtler.color)
      + Text(text[range]).foregroundStyle(Asset.Colors.primary.color)
      + Text(text[range.upperBound...]).foregroundStyle(Asset.Colors.neutralSubtler.color)
  }

  /// 버튼 1개 = 가득, 여러 개 = 나란히. 결제하기와 보고서 제출, 보기는 primary.
  private func actionButtons() -> some View {
    HStack(spacing: 8) {
      ForEach(item.actions, id: \.self) { action in
        CrewButtonView(
          title: action.title,
          style: isPrimary(action) ? .primary : .secondary,
          size: .small
        ) {
          onAction(action)
        }
      }
    }
  }

  private func isPrimary(_ action: CrewCardActionType) -> Bool {
    action.isPrimary || action == .viewReport
  }
}
