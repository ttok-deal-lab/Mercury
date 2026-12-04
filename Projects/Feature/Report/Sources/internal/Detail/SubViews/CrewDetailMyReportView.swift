//
//  CrewDetailMyReportView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import UIComponent

/// 내 보고서: 내지 않았으면 '아직 제출하지 않았어요' (C5), 냈으면 보고서 카드와 공개 범위, 적립 (C5-1)
struct CrewDetailMyReportView: View {

  /// 내가 낸 보고서 (대상마다 하나)
  let myReports: [CrewMyReport]
  /// 크루원 보고서 목록에서 찾은 내 보고서 제목 (보고서 ID → 제목)
  let titles: [Int: String]
  let onTap: (Int) -> Void

  /// 크루원 보고서 첫 제출 리워드 (정책: 크루당 1회 2,000P)
  private static var rewardPoint: Int { 2_000 }

  var body: some View {
    if myReports.isEmpty {
      notSubmitted()
    } else {
      VStack(spacing: 12) {
        ForEach(Array(myReports.enumerated()), id: \.element.id) { index, report in
          // 리워드는 크루당 한 번이라 첫 보고서에만 적립을 적는다.
          submittedCard(report, showsReward: index == 0)
        }
      }
    }
  }

  // MARK: - private method

  private func notSubmitted() -> some View {
    HStack(spacing: 12) {
      docIcon(color: Asset.Colors.neutralSubtler.color)

      Text(L10n.crewDetailReportNotSubmitted)
        .fonts(.bodyMediumBold)
        .foregroundStyle(Asset.Colors.neutral.color)

      Spacer(minLength: 0)
    }
    .padding(.horizontal, 20)
    .frame(height: 76)
    .background(Asset.Colors.neutralLight.color)
    .clipShape(RoundedRectangle(cornerRadius: 12))
  }

  private func submittedCard(_ report: CrewMyReport, showsReward: Bool) -> some View {
    Button {
      onTap(report.id)
    } label: {
      HStack(spacing: 12) {
        docIcon(color: Asset.Colors.primary.color)

        VStack(alignment: .leading, spacing: 2) {
          Text(titles[report.id] ?? report.targetName ?? L10n.crewDetailTargetNote)
            .fonts(.bodyMediumBold)
            .foregroundStyle(Asset.Colors.neutral.color)
            .lineLimit(1)

          // 정보 구분은 기호 없이 글자 굵기와 간격으로 한다.
          HStack(spacing: 8) {
            Text(report.visibility.title)
              .fonts(.bodyMiniMedium)
            if showsReward {
              Text(L10n.crewDetailReportRewardDone(CrewFormat.point(Self.rewardPoint)))
                .fonts(.bodyMiniRegular)
            }
          }
          .foregroundStyle(Asset.Colors.neutralSubtler.color)
        }

        Spacer(minLength: 8)

        Asset.Images.arrowRightNoShaftGray.image
          .resizable()
          .frame(width: 16, height: 16)
      }
      .padding(.horizontal, 20)
      .frame(minHeight: 76)
      .background(Asset.Colors.neutralWhite.color)
      .clipShape(RoundedRectangle(cornerRadius: 12))
      .overlay {
        RoundedRectangle(cornerRadius: 12)
          .stroke(Asset.Colors.neutralWeak.color, lineWidth: 1)
      }
      .contentShape(Rectangle())
    }
    .buttonStyle(.plain)
  }

  /// 와이어프레임의 선 문서 아이콘과 같은 시스템 심볼
  private func docIcon(color: Color) -> some View {
    Image(systemName: "doc.text")
      .font(.system(size: 15, weight: .regular))
      .foregroundStyle(color)
      .frame(width: 20, height: 20)
  }
}
