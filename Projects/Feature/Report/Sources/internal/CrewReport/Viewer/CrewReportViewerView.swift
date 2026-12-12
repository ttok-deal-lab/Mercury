//
//  CrewReportViewerView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import AppFoundation
import Domain
import Router
import UIComponent

/// 크루장 보고서 보기 (C8-1). 미리보기면 앞 n쪽까지와 '○원에 구매하기', 산 뒤나 올린 크루장은 전체를 본다.
struct CrewReportViewerView: View {
  @EnvironmentObject private var coordinator: NavigationCoordinator<FeatureRoute>
  @State private var modelData: CrewReportViewerModelData

  init(scheduleID: Int, reportID: Int, isPreview: Bool, crewReportUsecase: CrewReportUsecasable) {
    self.modelData = CrewReportViewerModelData(
      scheduleID: scheduleID,
      reportID: reportID,
      isPreview: isPreview,
      crewReportUsecase: crewReportUsecase
    )
  }

  var body: some View {
    VStack(spacing: .zero) {
      MercuryNavigationBar(modelData.report?.title ?? "") {
        Button {
          coordinator.pop()
        } label: {
          Asset.Images.arrowLeft.image
        }
      }

      ZStack(alignment: .bottom) {
        if let fileURL = modelData.fileURL {
          MercuryPDFView(url: fileURL, currentPage: $modelData.currentPage, pageCount: $modelData.pageCount)
        } else {
          Asset.Colors.neutralWeak.color
        }

        if modelData.totalPageCount > 0 {
          CrewReportPageIndicatorView(currentPage: modelData.currentPage, pageCount: modelData.totalPageCount)
            .padding(.bottom, 16)
        }
      }

      if modelData.showsPurchase, let report = modelData.report {
        purchaseBar(report: report)
      }
    }
    .background(Asset.Colors.neutralWhite.color)
    .navigationBarBackButtonHidden()
    .loading(modelData.isLoading || modelData.isPurchasing)
    .alert(error: $modelData.error) {
      if modelData.fileURL == nil {
        coordinator.pop()
      }
    }
    .task {
      await modelData.onAppear()
    }
  }

  // MARK: - private method

  /// 미리보기는 앞 3쪽까지예요. + 9,900원에 구매하기
  private func purchaseBar(report: CrewLeaderReport) -> some View {
    VStack(alignment: .leading, spacing: 8) {
      Text(L10n.crewReportViewerPreviewLimit(report.previewPageCount))
        .fonts(.bodyMiniRegular)
        .foregroundStyle(Asset.Colors.neutralSubtler.color)

      CrewButtonView(
        title: L10n.crewReportViewerPurchase(CrewFormat.won(report.applicablePrice)),
        size: .regular,
        isEnabled: !modelData.isPurchasing
      ) {
        Task {
          guard let orderID = await modelData.purchase() else {
            // 결제 없이 구매가 끝났으면 크루장 보고서 화면으로 돌아가 구매 후 모습을 보여준다.
            if modelData.report?.isPurchased == true {
              coordinator.pop()
            }
            return
          }
          // 결제를 마치면 결제 화면만 닫혀 크루장 보고서 화면(구매 후)으로 돌아가도록 미리보기를 먼저 닫는다.
          coordinator.pop()
          coordinator.push(.report(ReportRoute(route: .crewReportPayment(
            scheduleID: modelData.scheduleID,
            reportID: modelData.reportID,
            orderID: orderID
          ))))
        }
      }
    }
    .padding(.horizontal, 20)
    .padding(.top, 12)
    .padding(.bottom, 16)
    .background(Asset.Colors.neutralWhite.color)
  }
}
