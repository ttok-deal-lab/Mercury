//
//  AuctionRelatedCrewSectionView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import Router
import UIComponent

/// 매물 상세(A11) 아래 '이 물건 임장크루 n', '이 물건 크루장 보고서 n'.
/// 앱은 Router 의 `AuctionRelatedCrewSectionViewable` 래퍼로 매물 상세에 넣는다. 둘 다 없으면 아무것도 그리지 않는다.
public struct AuctionRelatedCrewSectionView: View {
  @EnvironmentObject private var coordinator: NavigationCoordinator<FeatureRoute>
  @State private var modelData: AuctionRelatedCrewModelData

  public init(
    salesID: Int,
    crewScheduleUsecase: CrewScheduleUsecasable,
    crewReportUsecase: CrewReportUsecasable
  ) {
    self.modelData = AuctionRelatedCrewModelData(
      salesID: salesID,
      crewScheduleUsecase: crewScheduleUsecase,
      crewReportUsecase: crewReportUsecase
    )
  }

  public var body: some View {
    VStack(alignment: .leading, spacing: 0) {
      if !modelData.crews.isEmpty {
        sectionHeader(L10n.crewPropertyCrewTitle("\(modelData.crews.count)"))
        VStack(spacing: 12) {
          ForEach(modelData.crews) { item in
            Button {
              coordinator.push(.report(ReportRoute(route: .crewDetail(scheduleID: item.id))))
            } label: {
              ReportCrewItemView(item: item)
            }
            .buttonStyle(.plain)
          }
        }
        .padding(.horizontal, 20)
        .padding(.bottom, 24)
      }

      if !modelData.reports.isEmpty {
        sectionHeader(L10n.crewPropertyReportTitle("\(modelData.reports.count)"))
        VStack(spacing: 12) {
          ForEach(modelData.reports) { report in
            PropertyLeaderReportCardView(report: report) {
              open(report)
            }
          }
        }
        .padding(.horizontal, 20)
        .padding(.bottom, 24)
      }
    }
    .task {
      await modelData.load()
    }
  }

  /// 구분 띠(10)와 섹션 제목. 섹션이 있을 때만 그린다.
  private func sectionHeader(_ title: String) -> some View {
    VStack(alignment: .leading, spacing: 0) {
      Asset.Colors.neutralWeak.color
        .frame(height: 10)
      Text(title)
        .fonts(.titleMediumBold)
        .foregroundStyle(Asset.Colors.neutral.color)
        .padding(.top, 24)
        .padding(.bottom, 20)
        .padding(.horizontal, 20)
    }
  }

  /// 보는 사람 역할에 맞는 크루장 보고서 화면 (크루원 아님 C7-1, 크루원 C7, 구매 후 C8). 역할은 화면이 보고서를 받아 가린다.
  private func open(_ report: CrewLeaderReport) {
    coordinator.push(.report(ReportRoute(route: .crewLeaderReport(scheduleID: report.crewScheduleId, reportID: report.id))))
  }
}
