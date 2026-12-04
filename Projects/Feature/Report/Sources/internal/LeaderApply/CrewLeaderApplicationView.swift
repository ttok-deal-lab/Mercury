//
//  CrewLeaderApplicationView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import AppFoundation
import Domain
import Router
import UIComponent

/// 크루장 신청 내용 (D2-1). 심사 중에 낸 내용을 읽기만 한다. 결과는 알림으로 온다.
struct CrewLeaderApplicationView: View {
  @EnvironmentObject private var coordinator: NavigationCoordinator<FeatureRoute>
  @State private var modelData: CrewLeaderApplicationModelData

  init(crewLeaderUsecase: CrewLeaderUsecasable) {
    self.modelData = CrewLeaderApplicationModelData(crewLeaderUsecase: crewLeaderUsecase)
  }

  var body: some View {
    VStack(spacing: .zero) {
      MercuryNavigationBar(L10n.crewLeaderApplicationTitle) {
        Button {
          coordinator.pop()
        } label: {
          Asset.Images.arrowLeft.image
        }
      }

      if let info = modelData.info {
        ScrollView(.vertical) {
          VStack(alignment: .leading, spacing: 24) {
            pendingBox()
            rows(info)
          }
          .padding(.horizontal, 20)
          .padding(.top, 16)
          .padding(.bottom, 20)
        }
      } else {
        Spacer(minLength: 0)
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

  /// 심사 중 안내 (D2-1 위쪽 상자)
  private func pendingBox() -> some View {
    HStack(alignment: .top, spacing: 11) {
      // 피그마: 선 시계 아이콘 12pt (#aeb7bc)
      Image(systemName: "clock")
        .font(.system(size: 12))
        .foregroundStyle(Asset.Colors.neutralSubtle.color)
        .padding(.top, 4)

      VStack(alignment: .leading, spacing: 4) {
        Text(L10n.crewLeaderApplicationPending)
        Text(L10n.crewLeaderBannerPendingDesc)
      }
      .fonts(.bodyMiniRegular)
      .foregroundStyle(Asset.Colors.neutralSubtler.color)

      Spacer(minLength: 0)
    }
    .padding(.horizontal, 19)
    .padding(.vertical, 12)
    .background(Asset.Colors.neutralLight.color)
    .clipShape(RoundedRectangle(cornerRadius: 8))
  }

  private func rows(_ info: CrewLeaderInfo) -> some View {
    VStack(alignment: .leading, spacing: 20) {
      row(L10n.crewLeaderApplyName, info.name)
      row(L10n.crewLeaderApplyRegion, info.activityRegion)

      if !info.links.isEmpty {
        labeled(L10n.crewLeaderApplySns) {
          VStack(alignment: .leading, spacing: 6) {
            ForEach(info.links, id: \.self) { link in
              HStack(alignment: .firstTextBaseline, spacing: 10) {
                Text(link.name)
                  .fonts(.bodyMediumRegular)
                  .foregroundStyle(Asset.Colors.neutral.color)
                Text(link.url)
                  .fonts(.bodyMediumRegular)
                  .foregroundStyle(Asset.Colors.neutral.color)
                  .lineLimit(1)
                  .truncationMode(.middle)
              }
            }
          }
        }
      }

      row(L10n.crewLeaderApplyContact, info.contact)
      row(L10n.crewLeaderApplyCareer, info.investmentYears.map { L10n.crewLeaderApplicationYears($0) })
      row(L10n.crewLeaderApplyCertification, info.certifications)
      row(L10n.crewLeaderApplyPortfolio, info.portfolioFileName)
      row(L10n.crewLeaderApplyIntro, info.introduction)

      if let appliedAt = info.appliedAt {
        HStack(spacing: 10) {
          Text(L10n.crewLeaderApplicationDate)
            .foregroundStyle(Asset.Colors.neutral.color)
          Text(CrewFormat.shortDate(appliedAt))
            .foregroundStyle(Asset.Colors.neutralSubtler.color)
        }
        .fonts(.bodyMiniRegular)
      }
    }
  }

  /// 값이 없는 항목은 그리지 않는다.
  @ViewBuilder
  private func row(_ label: String, _ value: String?) -> some View {
    if let value, !value.isEmpty {
      labeled(label) {
        Text(value)
          .fonts(.bodyMediumRegular)
          .foregroundStyle(Asset.Colors.neutral.color)
          .fixedSize(horizontal: false, vertical: true)
      }
    }
  }

  private func labeled<Content: View>(_ label: String, @ViewBuilder content: () -> Content) -> some View {
    VStack(alignment: .leading, spacing: 10) {
      Text(label)
        .fonts(.bodyMiniBold)
        .foregroundStyle(Asset.Colors.neutral.color)
      content()
    }
    .frame(maxWidth: .infinity, alignment: .leading)
  }
}
