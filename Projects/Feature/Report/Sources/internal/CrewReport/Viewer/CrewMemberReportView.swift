//
//  CrewMemberReportView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import AppFoundation
import Domain
import Router
import UIComponent

/// 크루원 보고서 보기 (C8-3). 볼 수 없는 보고서(REPORT_LOCKED)면 안내하고 닫는다.
struct CrewMemberReportView: View {
  @EnvironmentObject private var coordinator: NavigationCoordinator<FeatureRoute>
  @State private var modelData: CrewMemberReportModelData

  init(scheduleID: Int, reportID: Int, crewReportUsecase: CrewReportUsecasable) {
    self.modelData = CrewMemberReportModelData(scheduleID: scheduleID, reportID: reportID, crewReportUsecase: crewReportUsecase)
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

        if modelData.pageCount > 0 {
          CrewReportPageIndicatorView(currentPage: modelData.currentPage, pageCount: modelData.pageCount)
            .padding(.bottom, 16)
        }
      }

      if let report = modelData.report {
        authorBar(report: report)
      }
    }
    .background(Asset.Colors.neutralWhite.color)
    .navigationBarBackButtonHidden()
    .loading(modelData.isLoading)
    .alert(error: $modelData.error) {
      if modelData.fileURL == nil {
        coordinator.pop()
      }
    }
    .onChange(of: modelData.isLocked) { _, isLocked in
      if isLocked {
        presentLockedAlert()
      }
    }
    .task {
      await modelData.onAppear()
    }
  }

  // MARK: - private method

  /// 작성자, 대상, 공개 범위
  private func authorBar(report: CrewReport) -> some View {
    HStack(spacing: 12) {
      CrewAvatarView(size: 40)

      VStack(alignment: .leading, spacing: 2) {
        if let nickname = report.nickname?.trimmedOrNil {
          Text(nickname)
            .fonts(.bodyMediumRegular)
            .foregroundStyle(Asset.Colors.neutral.color)
        }
        if let targetName = report.targetName?.trimmedOrNil {
          Text(targetName)
            .fonts(.bodyMiniRegular)
            .foregroundStyle(Asset.Colors.neutralSubtler.color)
        }
      }
      .lineLimit(1)

      Spacer(minLength: 0)

      CrewStatusLabelView(title: report.visibility.viewerTitle, tone: .neutral)
    }
    .padding(.horizontal, 20)
    .padding(.vertical, 12)
    .background(Asset.Colors.neutralWhite.color)
  }

  private func presentLockedAlert() {
    MercuryAlert.shared.present(
      type: .confirmable(
        information: AlertConfirmInformation(
          title: L10n.crewReportViewerLockedTitle,
          description: L10n.crewReportViewerLockedDesc,
          confirmButtonTitle: L10n.commonConfirm,
          onConfirm: {
            coordinator.pop()
          }
        )
      )
    )
  }
}
