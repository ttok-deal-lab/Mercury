//
//  ReportCrewItemView.swift
//  Report
//
//  Created by 최수훈 on 10/8/26.
//

import SwiftUI

import UIComponent

/// 크루 카드 (v10 A1). 정보 구분은 기호 대신 글자 스타일과 간격으로 한다.
struct ReportCrewItemView: View {

  let item: ReportCrewItem
  var footer: ReportCrewCardFooterType = .leader

  var body: some View {
    // 크루장 센터·운영 중 카드(피그마 D3-1, D4)는 구분선 위아래가 16
    VStack(alignment: .leading, spacing: footer == .leader ? 12 : 16) {
      VStack(alignment: .leading, spacing: 8) {
        HStack(alignment: .center, spacing: 4) {
          CrewStatusLabelView(title: item.status.title, tone: item.status.tone)

          if let countdown = item.countdown {
            CrewCountdownLabelView(countdown: countdown)
          }

          Spacer()

          Text(CrewFormat.fee(item.cost))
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
      case .draft:
        Text(L10n.crewActionContinueDraft)
          .fonts(.bodyMicroRegular)
          .foregroundStyle(Asset.Colors.primary.color)
          .frame(maxWidth: .infinity, alignment: .leading)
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

  /// 예) 10.29(목) 19:00  동작구 사당동  물건 2곳 — 첫 항목만 진하게
  private func metaRow() -> some View {
    HStack(spacing: 6) {
      if let meetingStartAt = item.meetingStartAt {
        Text(CrewFormat.listDateTime(meetingStartAt))
          .fonts(footer == .leader ? .bodyMicroMedium : .bodyMicroRegular)
          .foregroundStyle(Asset.Colors.neutral.color)
      }

      Group {
        if !item.regionName.isEmpty {
          Text(item.regionName)
        }
        Text(CrewFormat.propertyCount(item.propertyCount, hasTargetNote: item.hasTargetNote))
      }
      .fonts(.bodyMicroRegular)
      .foregroundStyle(Asset.Colors.neutralSubtler.color)
    }
    .lineLimit(1)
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

        Text(item.leaderRating.map(CrewFormat.rating) ?? L10n.reportCrewListLeaderNew)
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
        Text(CrewFormat.seat(current: item.currentCount, capacity: item.capacity))
          .foregroundStyle(Asset.Colors.neutral.color)
      }
      .fonts(.bodyMicroRegular)

      Spacer()

      if item.status == .recruiting, item.remainingToSuccess > 0 {
        Text(CrewFormat.remainingToSuccess(item.remainingToSuccess))
          .fonts(.bodyMicroRegular)
          .foregroundStyle(Asset.Colors.neutralSubtler.color)
      }

      seatBar()
    }
    .frame(minHeight: 24)
  }

  /// 모집예정은 정원만, 모집이 끝난 크루(검색 결과의 성사 크루)는 '모집 마감', 그 밖에는 크루원 n/정원과 모집 막대
  private func seatInfo() -> some View {
    HStack(spacing: 8) {
      if item.status == .success {
        Text(L10n.crewStatusRecruitClosed)
          .fonts(.bodyMicroRegular)
          .foregroundStyle(Asset.Colors.neutralSubtle.color)
      } else if item.status == .completed {
        // 크루장 프로필의 완료된 임장(B2-1): 참여한 사람 수와 다 찬 회색 막대
        Text(CrewFormat.participated(item.currentCount))
          .fonts(.bodyMicroRegular)
          .foregroundStyle(Asset.Colors.neutralSubtle.color)
      } else if item.status == .upcoming {
        Text(CrewFormat.capacity(item.capacity))
          .fonts(.bodyMicroRegular)
          .foregroundStyle(Asset.Colors.neutralSubtler.color)
      } else {
        Text(CrewFormat.seat(current: item.currentCount, capacity: item.capacity))
          .fonts(.bodyMicroRegular)
          .foregroundStyle(item.isSeatCritical ? Asset.Colors.critical.color : Asset.Colors.neutralSubtler.color)
      }

      seatBar()
    }
  }

  private func seatBar() -> some View {
    CrewSeatBarView(
      filledRatio: item.status == .upcoming ? nil : item.filledRatio,
      isCritical: item.isSeatCritical,
      isClosed: (item.status == .success || item.status == .completed) && footer == .leader,
      height: footer == .leader ? 4 : 6
    )
  }
}
