//
//  CrewLeaderReportHeaderView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import UIComponent

/// 크루장 보고서 위쪽: 라벨(대상, 판매 중, 구매 완료), 제목, 한 줄 정보
struct CrewLeaderReportHeaderView: View {

  let report: CrewLeaderReport
  let role: CrewLeaderReportRoleType
  let likeCount: Int

  var body: some View {
    VStack(alignment: .leading, spacing: .zero) {
      label()

      Text(report.title)
        .fonts(.titleLargeBold)
        .foregroundStyle(Asset.Colors.neutral.color)
        .fixedSize(horizontal: false, vertical: true)
        .padding(.top, 16)

      HStack(spacing: 12) {
        ForEach(Array(metaItems.enumerated()), id: \.offset) { index, item in
          Text(item)
            .foregroundStyle(index == 0 ? Asset.Colors.neutral.color : Asset.Colors.neutralSubtler.color)
        }
      }
      .fonts(.bodyMiniMedium)
      .lineLimit(1)
      .padding(.top, 8)
    }
    .frame(maxWidth: .infinity, alignment: .leading)
  }

  // MARK: - private method

  /// 사기 전에는 대상, 올린 크루장은 판매 중, 산 사람은 구매 완료
  @ViewBuilder
  private func label() -> some View {
    switch role {
    case .memberPrice, .listPrice:
      if let targetName = report.targetName?.trimmedOrNil {
        CrewStatusLabelView(title: targetName, tone: .neutral, size: .large)
      }
    case .uploader:
      CrewStatusLabelView(title: L10n.crewLeaderReportOnSale, tone: .primary, size: .large)
    case .purchased:
      CrewStatusLabelView(title: L10n.crewLeaderReportPurchased, tone: .neutral, size: .large)
    }
  }

  /// 예) 봉천임장왕   10.13(화) 등록   좋아요 32 — 첫 항목만 진하게
  private var metaItems: [String] {
    let date = report.createdAt.map { L10n.crewPropertyReportDate(CrewFormat.shortDate($0)) }
    let like = L10n.crewPropertyReportLike(CrewFormat.decimal(likeCount))
    switch role {
    case .memberPrice, .listPrice:
      return [report.leaderName, date, like].compactMap { $0 }
    case .uploader:
      return [report.targetName, date, like].compactMap { $0 }
    case .purchased:
      // 산 뒤에는 좋아요가 아래 버튼으로 옮겨 간다.
      return [report.targetName, report.leaderName, date].compactMap { $0 }
    }
  }
}
