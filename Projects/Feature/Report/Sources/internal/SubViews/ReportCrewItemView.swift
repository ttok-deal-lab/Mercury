//
//  ReportCrewItemView.swift
//  Report
//
//  Created by 최수훈 on 10/8/26.
//

import SwiftUI

import UIComponent

/// 크루 카드 (v3 A1). 정보 구분은 'ㅣ' 대신 글자 스타일과 간격으로 한다.
struct ReportCrewItemView: View {

  let item: ReportCrewItem
  var footer: ReportCrewCardFooterType = .leader

  private static let barWidth: CGFloat = 48

  private static let meetingFormatter: DateFormatter = {
    let formatter = DateFormatter()
    formatter.dateFormat = "MM.dd(E) HH:mm"
    return formatter
  }()

  private static let costFormatter: NumberFormatter = {
    let formatter = NumberFormatter()
    formatter.numberStyle = .decimal
    return formatter
  }()

  var body: some View {
    VStack(alignment: .leading, spacing: 12) {
      VStack(alignment: .leading, spacing: 8) {
        HStack(alignment: .center, spacing: 4) {
          label(item.status.title, textColor: item.status.textColor, backgroundColor: item.status.backgroundColor)

          if let countdownTitle {
            label(
              countdownTitle,
              textColor: item.isCountdownCritical ? Asset.Colors.critical.color : Asset.Colors.neutralSubtler.color,
              backgroundColor: item.isCountdownCritical ? Asset.Colors.criticalWeak.color : Asset.Colors.neutralWeak.color
            )
          }

          Spacer()

          Text(costText)
            .fonts(.bodySmallBold)
            .foregroundStyle(Asset.Colors.neutral.color)
        }

        Text(item.title)
          .fonts(.bodyLargeBold)
          .foregroundStyle(Asset.Colors.neutral.color)
          .lineLimit(1)

        metaRow()
      }

      Rectangle()
        .fill(Asset.Colors.gray150.color)
        .frame(height: 1)

      switch footer {
      case .leader:
        HStack(spacing: 8) {
          leaderInfo()

          Spacer()

          seatInfo()
        }
      case .crewMember:
        crewMemberInfo()
      }
    }
    .padding(16)
    .frame(maxWidth: .infinity, alignment: .leading)
    .background(Asset.Colors.neutralWhite.color)
    .clipShape(RoundedRectangle(cornerRadius: 12))
    .overlay {
      RoundedRectangle(cornerRadius: 12)
        .stroke(Asset.Colors.gray150.color, lineWidth: 1)
    }
  }

  // MARK: - private method

  private var costText: String {
    guard item.cost > 0 else { return L10n.reportCrewListFree }
    let cost = Self.costFormatter.string(from: NSNumber(value: item.cost)) ?? "\(item.cost)"
    return L10n.commonWon(cost)
  }

  /// 모집예정은 오픈 D-n, 모집중은 마감 D-n (당일 D-day)
  private var countdownTitle: String? {
    guard let days = item.countdownDays else { return nil }
    let value = days == 0 ? "day" : "\(days)"
    switch item.status {
    case .upcoming: return L10n.reportCrewListOpen(value)
    case .recruiting: return L10n.reportCrewListDeadline(value)
    case .success: return L10n.reportCrewListMeeting(value)
    case .draft, .completed, .failed, .cancelled: return nil
    }
  }

  /// 예) 10.29(목) 19:00  동작구 사당동  물건 2곳 — 첫 항목만 진하게
  private func metaRow() -> some View {
    HStack(spacing: 6) {
      if let meetingStartAt = item.meetingStartAt {
        Text(Self.meetingFormatter.string(from: meetingStartAt))
          .fonts(.bodyMicroMedium)
          .foregroundStyle(Asset.Colors.neutral.color)
      }

      Group {
        if !item.regionName.isEmpty {
          Text(item.regionName)
        }
        Text(L10n.reportCrewListPropertyCount(item.propertyCount))
      }
      .fonts(.bodyMicroRegular)
      .foregroundStyle(Asset.Colors.neutralSubtler.color)
    }
    .lineLimit(1)
  }

  private func label(_ title: String, textColor: Color, backgroundColor: Color) -> some View {
    Text(title)
      .fonts(.captionLargeMedium)
      .foregroundStyle(textColor)
      .padding(.vertical, 3)
      .padding(.horizontal, 6)
      .background(backgroundColor)
      .clipShape(RoundedRectangle(cornerRadius: 4))
  }

  @ViewBuilder
  private func leaderInfo() -> some View {
    if let leaderName = item.leaderName {
      HStack(spacing: 6) {
        Asset.Images.person.image
          .renderingMode(.template)
          .resizable()
          .scaledToFit()
          .foregroundStyle(Asset.Colors.neutralSubtle.color)
          .padding(4)
          .frame(width: 24, height: 24)
          .background(Asset.Colors.neutralWeak.color)
          .clipShape(Circle())

        Text(leaderName)
          .fonts(.bodyMicroMedium)
          .foregroundStyle(Asset.Colors.neutral.color)

        Text(item.leaderRating.map { L10n.reportCrewListRating(String(format: "%.1f", $0)) } ?? L10n.reportCrewListLeaderNew)
          .fonts(.bodyMicroRegular)
          .foregroundStyle(Asset.Colors.neutralSubtler.color)
      }
      .lineLimit(1)
    }
  }

  /// 크루장 센터: 크루원 n/정원명 + 성사까지 n명 (모집중일 때만) + 모집 막대
  private func crewMemberInfo() -> some View {
    HStack(spacing: 8) {
      HStack(spacing: 4) {
        Text(L10n.reportLeaderCenterCrewMember)
          .foregroundStyle(Asset.Colors.neutralSubtler.color)
        Text(L10n.reportCrewListSeat(item.currentCount, item.capacity))
          .foregroundStyle(Asset.Colors.neutral.color)
      }
      .fonts(.bodyMicroRegular)

      Spacer()

      if item.status == .recruiting, item.remainingToSuccess > 0 {
        Text(L10n.reportLeaderCenterSuccessRemaining(item.remainingToSuccess))
          .fonts(.bodyMicroRegular)
          .foregroundStyle(Asset.Colors.neutralSubtler.color)
      }

      seatBar()
    }
  }

  /// 모집예정은 정원만, 그 밖에는 크루원 n/정원과 모집 막대
  private func seatInfo() -> some View {
    HStack(spacing: 8) {
      if item.status == .upcoming {
        Text(L10n.reportCrewListCapacity(item.capacity))
          .fonts(.bodyMicroRegular)
          .foregroundStyle(Asset.Colors.neutralSubtler.color)
      } else {
        Text(L10n.reportCrewListSeat(item.currentCount, item.capacity))
          .fonts(.bodyMicroRegular)
          .foregroundStyle(item.isSeatCritical ? Asset.Colors.critical.color : Asset.Colors.neutralSubtler.color)
      }

      seatBar()
    }
  }

  private func seatBar() -> some View {
    Capsule()
      .fill(Asset.Colors.neutralWeak.color)
      .frame(width: Self.barWidth, height: 4)
      .overlay(alignment: .leading) {
        if item.status != .upcoming {
          Capsule()
            .fill(item.isSeatCritical ? Asset.Colors.critical.color : Asset.Colors.primary.color)
            .frame(width: Self.barWidth * item.filledRatio)
        }
      }
  }
}
