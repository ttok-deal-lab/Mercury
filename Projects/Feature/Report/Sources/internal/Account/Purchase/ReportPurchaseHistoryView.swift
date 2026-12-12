//
//  ReportPurchaseHistoryView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import Router
import UIComponent

/// 보고서 구매 내역 (C8-2). 구매한 크루장 보고서를 최근 구매순으로 보여준다.
struct ReportPurchaseHistoryView: View {
  @EnvironmentObject private var coordinator: NavigationCoordinator<FeatureRoute>
  @State private var modelData: ReportPurchaseHistoryModelData

  init(orderUsecase: CrewOrderUsecasable) {
    self.modelData = ReportPurchaseHistoryModelData(orderUsecase: orderUsecase)
  }

  var body: some View {
    VStack(spacing: 0) {
      MercuryNavigationBar(L10n.settingReportSalesHistory) {
        Button {
          coordinator.pop()
        } label: {
          Asset.Images.arrowLeft.image
        }
      }

      ScrollView {
        LazyVStack(spacing: 12) {
          if modelData.hasLoaded && modelData.orders.isEmpty {
            Text(L10n.crewPurchaseEmpty)
              .fonts(.bodyMiniMedium)
              .foregroundStyle(Asset.Colors.neutralSubtler.color)
              .frame(maxWidth: .infinity)
              .padding(.top, 120)
          }

          ForEach(modelData.orders) { order in
            ReportPurchaseCardView(order: order) {
              open(order)
            }
            .task {
              await modelData.loadNextPageIfNeeded(currentItem: order)
            }
          }
        }
        .padding(.top, 16)
        .padding(.horizontal, 20)
        .padding(.bottom, 20)
      }
      .refreshable {
        await modelData.refresh()
      }
    }
    .background(.white)
    .navigationBarBackButtonHidden()
    .alert(error: $modelData.error)
    .task {
      await modelData.onAppear()
    }
  }

  /// 카드 → 크루장 보고서(C8, 열기와 다운로드). 결제 전 주문이면 같은 화면이 사기 전(C7)으로 보인다.
  private func open(_ order: CrewOrder) {
    guard let scheduleID = order.report?.crewScheduleId ?? order.crewScheduleId,
          let reportID = order.report?.reportId ?? order.reportId else { return }
    coordinator.push(.report(ReportRoute(route: .crewLeaderReport(scheduleID: scheduleID, reportID: reportID))))
  }
}
