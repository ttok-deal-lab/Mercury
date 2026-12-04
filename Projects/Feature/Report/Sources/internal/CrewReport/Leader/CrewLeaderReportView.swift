//
//  CrewLeaderReportView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import AppFoundation
import Domain
import Router
import UIComponent

/// 크루장 보고서. 보는 사람에 따라 아래쪽이 바뀐다:
/// 크루원 할인가(C7) / 정가(C7-1)는 미리보기와 가격, 구매하기. 올린 크루장(C7-2)은 판매 현황과 보고서 열기.
/// 산 사람(C8)은 파일(열기, 다운로드), 좋아요, 무단 배포 안내.
struct CrewLeaderReportView: View {
  @EnvironmentObject private var coordinator: NavigationCoordinator<FeatureRoute>
  @State private var modelData: CrewLeaderReportModelData

  init(scheduleID: Int, reportID: Int, crewReportUsecase: CrewReportUsecasable) {
    self.modelData = CrewLeaderReportModelData(scheduleID: scheduleID, reportID: reportID, crewReportUsecase: crewReportUsecase)
  }

  var body: some View {
    VStack(spacing: .zero) {
      navigationBar()

      if let report = modelData.report, let role = modelData.role {
        ScrollView(.vertical) {
          VStack(alignment: .leading, spacing: .zero) {
            CrewLeaderReportHeaderView(report: report, role: role, likeCount: modelData.likeCount)
              .padding(.top, 20)

            content(report: report, role: role)
              .padding(.top, 20)
          }
          .padding(.horizontal, 20)
          .padding(.bottom, 24)
        }

        bottomButton(report: report, role: role)
      } else {
        Spacer(minLength: 0)
      }
    }
    .background(Asset.Colors.neutralWhite.color)
    .navigationBarBackButtonHidden()
    .loading(modelData.isLoading || modelData.isPurchasing || modelData.isDownloading)
    .alert(error: $modelData.error) {
      // 처음부터 불러오지 못했으면 보여줄 내용이 없어 화면을 닫는다.
      if modelData.report == nil {
        coordinator.pop()
      }
    }
    .fileExporter(
      isPresented: Binding(
        get: { modelData.exportDocument != nil },
        set: { if !$0 { modelData.exportDocument = nil } }
      ),
      document: modelData.exportDocument,
      contentType: .pdf,
      defaultFilename: modelData.exportFileName
    ) { result in
      if case .success = result {
        MercuryToast.shared.present(title: L10n.crewLeaderReportDownloaded, toastType: .common)
      }
    }
    .onReceive(NotificationCenter.default.publisher(for: .crewReportDidPurchase)) { notification in
      guard notification.object as? Int == modelData.reportID else { return }
      Task { await modelData.onAppear() }
    }
    .task {
      await modelData.onAppear()
    }
  }

  // MARK: - private method

  private func navigationBar() -> some View {
    MercuryNavigationBar(
      L10n.crewActionLeaderReport,
      leftButtons: {
        Button {
          coordinator.pop()
        } label: {
          Asset.Images.arrowLeft.image
        }
      },
      rightButtons: {
        if let report = modelData.report, let shareURL = modelData.shareURL {
          ShareLink(item: shareURL, message: Text(report.title)) {
            Asset.Images.export.image
              .resizable()
              .frame(width: 24, height: 24)
          }
        }
      }
    )
  }

  @ViewBuilder
  private func content(report: CrewLeaderReport, role: CrewLeaderReportRoleType) -> some View {
    switch role {
    case .memberPrice, .listPrice:
      CrewLeaderReportPreviewBoxView(
        previewText: report.previewText,
        previewPageCount: report.previewPageCount,
        onOpenPreview: { openViewer(isPreview: true) }
      )

      CrewLeaderReportPriceBoxView(report: report)
        .padding(.top, 20)
    case .uploader:
      if let sales = report.sales {
        CrewLeaderReportSalesBoxView(sales: sales)
      }

      CrewReportNoticeView(icon: Image(systemName: "creditcard"), text: L10n.crewLeaderReportSettlementGuide)
        .padding(.top, 20)
    case .purchased:
      CrewLeaderReportFileCardView(
        fileName: report.fileName ?? report.title,
        fileSize: report.fileSize,
        isDownloading: modelData.isDownloading,
        onOpen: { openViewer(isPreview: false) },
        onDownload: { Task { await modelData.download() } }
      )

      if let previewText = report.previewText?.trimmedOrNil {
        Text(previewText)
          .lineSpacing(7)
          .fonts(.bodyMediumRegular)
          .foregroundStyle(Asset.Colors.neutral.color)
          .frame(maxWidth: .infinity, alignment: .leading)
          .fixedSize(horizontal: false, vertical: true)
          .padding(.top, 24)
      }

      CrewReportLikeButtonView(isLiked: modelData.isLiked, likeCount: modelData.likeCount) {
        Task { await modelData.toggleLike() }
      }
      .frame(maxWidth: .infinity)
      .padding(.top, 24)

      CrewReportNoticeView(icon: Asset.Images.infoLine.image, text: L10n.crewLeaderReportWarning)
        .padding(.top, 24)
    }
  }

  /// 사기 전은 구매하기, 올린 크루장은 보고서 열기, 산 뒤에는 버튼이 없다.
  @ViewBuilder
  private func bottomButton(report: CrewLeaderReport, role: CrewLeaderReportRoleType) -> some View {
    switch role {
    case .memberPrice, .listPrice:
      CrewBottomButtonBarView {
        CrewButtonView(title: L10n.crewLeaderReportPurchase, isEnabled: !modelData.isPurchasing) {
          purchase()
        }
      }
      .padding(.top, 12)
    case .uploader:
      CrewBottomButtonBarView {
        CrewButtonView(title: L10n.crewLeaderReportOpenReport) {
          openViewer(isPreview: false)
        }
      }
      .padding(.top, 12)
    case .purchased:
      EmptyView()
    }
  }

  private func openViewer(isPreview: Bool) {
    coordinator.push(.report(ReportRoute(route: .crewReportViewer(
      scheduleID: modelData.scheduleID,
      reportID: modelData.reportID,
      isPreview: isPreview
    ))))
  }

  /// 주문을 만들고 결제로 간다. 결제가 이미 끝났으면 화면이 구매 후로 바뀐다.
  private func purchase() {
    Task {
      guard let orderID = await modelData.purchase() else { return }
      coordinator.push(.report(ReportRoute(route: .crewReportPayment(
        scheduleID: modelData.scheduleID,
        reportID: modelData.reportID,
        orderID: orderID
      ))))
    }
  }
}
