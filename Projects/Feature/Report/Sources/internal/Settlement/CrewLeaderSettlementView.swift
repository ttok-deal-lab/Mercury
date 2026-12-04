//
//  CrewLeaderSettlementView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import AppFoundation
import Domain
import Router
import UIComponent

/// 정산 내역 (D8): 월 합계, 정산 예정일, 건별 내역
struct CrewLeaderSettlementView: View {
  @EnvironmentObject private var coordinator: NavigationCoordinator<FeatureRoute>
  @State private var modelData: CrewLeaderSettlementModelData

  init(settlementUsecase: CrewSettlementUsecasable) {
    self.modelData = CrewLeaderSettlementModelData(settlementUsecase: settlementUsecase)
  }

  var body: some View {
    VStack(spacing: .zero) {
      MercuryNavigationBar(L10n.reportLeaderCenterSettlement) {
        Button {
          coordinator.pop()
        } label: {
          Asset.Images.arrowLeft.image
        }
      }

      ScrollView(.vertical) {
        VStack(alignment: .leading, spacing: .zero) {
          monthNavigator()
            .padding(.horizontal, 20)
            .padding(.vertical, 16)

          if let settlement = modelData.settlement {
            summary(settlement)
              .padding(.horizontal, 20)

            pointInfo()
              .padding(.horizontal, 20)
              .padding(.top, 12)
              .padding(.bottom, 24)

            Rectangle()
              .fill(Asset.Colors.neutralWeak.color)
              .frame(height: 10)

            items(settlement)
              .padding(.horizontal, 20)
              .padding(.vertical, 24)
          }
        }
      }
    }
    .background(Asset.Colors.neutralWhite.color)
    .navigationBarBackButtonHidden()
    .loading(modelData.isLoading)
    .alert(error: $modelData.error)
    .task {
      await modelData.onAppear()
    }
  }

  // MARK: - private method

  private func monthNavigator() -> some View {
    HStack {
      Button {
        Task { await modelData.move(by: -1) }
      } label: {
        Asset.Images.arrowLeftNoShaft.image
          .resizable()
          .frame(width: 20, height: 20)
      }

      Spacer()

      Text(modelData.monthTitle)
        .fonts(.titleMediumBold)
        .foregroundStyle(Asset.Colors.neutral.color)

      Spacer()

      Button {
        Task { await modelData.move(by: 1) }
      } label: {
        Asset.Images.arrowRightNoShaft.image
          .resizable()
          .frame(width: 20, height: 20)
          .opacity(modelData.canGoNext ? 1 : 0.3)
      }
      .disabled(!modelData.canGoNext)
    }
  }

  private func summary(_ settlement: CrewLeaderSettlement) -> some View {
    VStack(spacing: .zero) {
      HStack {
        Text(L10n.crewSettlementExpected)
          .fonts(.bodySmallMedium)
          .foregroundStyle(Asset.Colors.neutralSubtler.color)
        Spacer()
        Text(CrewFormat.won(settlement.expectedPayoutAmount))
          .fonts(.titleMediumBold)
          .foregroundStyle(Asset.Colors.neutral.color)
      }
      .padding(16)

      VStack(spacing: 12) {
        if let from = settlement.payoutDateFrom, let to = settlement.payoutDateTo {
          CrewInfoRowView(label: L10n.crewSettlementDate, value: L10n.crewFormatRange(CrewFormat.shortDate(from), CrewFormat.shortDate(to)))
        }
        CrewInfoRowView(label: L10n.reportCrewListFee, value: CrewFormat.won(settlement.participationPayoutAmount))
        CrewInfoRowView(label: L10n.crewSettlementReportSales, value: CrewFormat.won(settlement.reportSalesPayoutAmount))
      }
      .padding(16)
      .background(Asset.Colors.neutralLight.color)
    }
    .clipShape(RoundedRectangle(cornerRadius: 8))
    .overlay {
      RoundedRectangle(cornerRadius: 8)
        .stroke(Asset.Colors.neutralWeak.color, lineWidth: 1)
    }
  }

  private func pointInfo() -> some View {
    HStack(spacing: 8) {
      Text("P")
        .fonts(.captionLargeMedium)
        .foregroundStyle(Asset.Colors.neutralSubtle.color)
        .frame(width: 16, height: 16)
        .overlay {
          Circle().stroke(Asset.Colors.neutralSubtle.color, lineWidth: 1)
        }
      Text(L10n.crewSettlementPointInfo)
        .fonts(.bodyMicroRegular)
        .foregroundStyle(Asset.Colors.neutralSubtle.color)
      Spacer(minLength: 0)
    }
    .padding(.horizontal, 16)
    .padding(.vertical, 12)
    .background(Asset.Colors.neutralLight.color)
    .clipShape(RoundedRectangle(cornerRadius: 8))
  }

  @ViewBuilder
  private func items(_ settlement: CrewLeaderSettlement) -> some View {
    VStack(alignment: .leading, spacing: 20) {
      Text(L10n.crewSettlementItems(settlement.items.count))
        .fonts(.titleMediumBold)
        .foregroundStyle(Asset.Colors.neutral.color)

      if settlement.items.isEmpty {
        Text(L10n.crewSettlementEmpty)
          .fonts(.bodySmallMedium)
          .foregroundStyle(Asset.Colors.neutralSubtler.color)
          .frame(maxWidth: .infinity)
          .padding(.vertical, 24)
      }

      ForEach(Array(settlement.items.enumerated()), id: \.offset) { _, item in
        VStack(alignment: .leading, spacing: 6) {
          HStack(spacing: 6) {
            CrewStatusLabelView(
              title: item.productType == .reportPurchase ? L10n.crewSettlementReportSales : L10n.reportCrewListFee,
              tone: item.productType == .reportPurchase ? .neutral : .primary
            )
            Text(item.title)
              .fonts(.bodySmallMedium)
              .foregroundStyle(Asset.Colors.neutral.color)
              .lineLimit(1)
          }

          HStack(spacing: 10) {
            Text(L10n.crewSettlementPaid(CrewFormat.won(item.paidAmount)))
              .fonts(.bodyMicroMedium)
              .foregroundStyle(Asset.Colors.neutral.color)
            Text(L10n.crewSettlementFee(CrewFormat.won(item.feeAmount)))
              .fonts(.bodyMicroRegular)
              .foregroundStyle(Asset.Colors.neutralSubtler.color)
            Spacer(minLength: 0)
            Text(CrewFormat.won(item.payoutAmount))
              .fonts(.bodySmallBold)
              .foregroundStyle(Asset.Colors.neutral.color)
          }
        }
      }
    }
  }
}
