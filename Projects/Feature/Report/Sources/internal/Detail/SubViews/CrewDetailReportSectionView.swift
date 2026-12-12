//
//  CrewDetailReportSectionView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import UIComponent

/// 상세의 보고서 섹션. 임장 완료 크루만 보고서가 있고, 보는 사람에 따라 3가지로 바뀐다.
/// 참가하지 않음(B1-8): 크루장 보고서 정가, 전체 공개 크루원 보고서, 잠김 안내
/// 참가했고 내기 전(C5): 내 보고서 '아직 제출하지 않았어요', 크루원 할인가, 잠긴 보고서 수
/// 참가했고 낸 뒤(C5-1): 내 보고서 카드(공개 범위), 크루원 보고서마다 공개 범위
struct CrewDetailReportSectionView: View {

  let schedule: CrewSchedule
  /// 보고서 섹션 응답. 임장 완료 크루만 받는다.
  let reportTab: CrewReportTab?
  var onOpenLeaderReport: (CrewLeaderReport) -> Void = { _ in }
  var onOpenMemberReport: (Int) -> Void = { _ in }

  var body: some View {
    VStack(alignment: .leading, spacing: .zero) {
      CrewDetailSectionHeaderView(title: L10n.crewDetailTabReport)

      if schedule.status != .completed {
        Text(L10n.crewDetailReportEmpty)
          .fonts(.bodySmallMedium)
          .foregroundStyle(Asset.Colors.neutralSubtler.color)
          .frame(maxWidth: .infinity)
      } else {
        VStack(alignment: .leading, spacing: 24) {
          if isMember {
            subsection(L10n.crewDetailReportMine) {
              CrewDetailMyReportView(myReports: myReports, titles: myReportTitles, onTap: onOpenMemberReport)
            }
          }

          if !leaderReports.isEmpty {
            subsection(L10n.crewMycrewLeaderReport) {
              VStack(spacing: 12) {
                ForEach(leaderReports) { report in
                  CrewDetailLeaderReportCardView(report: report) {
                    onOpenLeaderReport(report)
                  }
                }
              }
            }
          }

          if memberReportTotal > 0 {
            subsection(L10n.crewDetailReportMembers("\(memberReportTotal)")) {
              VStack(spacing: .zero) {
                ForEach(otherMemberReports) { report in
                  CrewDetailMemberReportRowView(report: report) {
                    onOpenMemberReport(report.id)
                  }
                }
                if lockedCount > 0 {
                  // 내기 전 크루원은 내면 열린다고, 참가하지 않은 사람은 크루원만 볼 수 있다고 알린다.
                  CrewDetailReportLockedView(lockedCount: lockedCount, isMember: isMember && myReports.isEmpty)
                    .padding(.top, otherMemberReports.isEmpty ? 0 : 4)
                }
              }
            }
          }

          if !isMember, leaderReports.isEmpty, memberReportTotal == 0 {
            Text(L10n.crewDetailReportNone)
              .fonts(.bodySmallMedium)
              .foregroundStyle(Asset.Colors.neutralSubtler.color)
              .frame(maxWidth: .infinity)
          }
        }
      }
    }
    .padding(.horizontal, 20)
    .padding(.bottom, 24)
  }

  // MARK: - private method

  /// 크루원으로 참가한 사람 (크루장은 자기 크루에 보고서를 내지 않는다)
  private var isMember: Bool {
    schedule.viewer?.match != nil && schedule.viewer?.role != .leader
  }

  private var myReports: [CrewMyReport] {
    reportTab?.myReports ?? schedule.viewer?.myReports ?? []
  }

  private var leaderReports: [CrewLeaderReport] {
    reportTab?.leaderReports ?? []
  }

  /// 내 보고서는 위에 따로 보여 크루원 보고서 목록에서 뺀다.
  private var otherMemberReports: [CrewReport] {
    let myIDs = Set(myReports.map(\.id))
    return (reportTab?.memberReports ?? []).filter { !myIDs.contains($0.id) }
  }

  private var lockedCount: Int {
    reportTab?.lockedMemberReportCount ?? 0
  }

  /// '크루원 보고서 n' 의 n: 볼 수 있는 것과 잠긴 것을 합친다.
  private var memberReportTotal: Int {
    otherMemberReports.count + lockedCount
  }

  private var myReportTitles: [Int: String] {
    Dictionary((reportTab?.memberReports ?? []).map { ($0.id, $0.title) }, uniquingKeysWith: { first, _ in first })
  }

  private func subsection<Content: View>(_ title: String, @ViewBuilder content: () -> Content) -> some View {
    VStack(alignment: .leading, spacing: 12) {
      Text(title)
        .fonts(.bodyMiniBold)
        .foregroundStyle(Asset.Colors.neutral.color)

      content()
    }
  }
}
