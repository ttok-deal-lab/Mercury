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
          VStack(alignment: .leading, spacing: .zero) {
            header(info)
              .padding(.horizontal, 20)
              .padding(.vertical, 24)

            Rectangle()
              .fill(Asset.Colors.neutralWeak.color)
              .frame(height: 10)

            rows(info)
              .padding(.horizontal, 20)
              .padding(.vertical, 24)
          }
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

  private func header(_ info: CrewLeaderInfo) -> some View {
    HStack(spacing: 16) {
      CachedAsyncImage(url: info.profileImageURL) { image in
        image
          .resizable()
          .scaledToFill()
      } placeholder: {
        Asset.Images.person.image
          .renderingMode(.template)
          .resizable()
          .scaledToFit()
          .foregroundStyle(Asset.Colors.neutralSubtle.color)
          .padding(14)
          .background(Asset.Colors.neutralWeak.color)
      }
      .frame(width: 64, height: 64)
      .clipShape(Circle())

      VStack(alignment: .leading, spacing: 4) {
        Text(info.name ?? "")
          .fonts(.titleMediumBold)
          .foregroundStyle(Asset.Colors.neutral.color)

        Text(L10n.crewLeaderApplicationPending)
          .fonts(.bodyMiniMedium)
          .foregroundStyle(Asset.Colors.primary.color)

        Text(L10n.crewLeaderBannerPendingDesc)
          .fonts(.bodyMicroRegular)
          .foregroundStyle(Asset.Colors.neutralSubtler.color)
      }
    }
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
                  .fonts(.bodyMiniMedium)
                  .foregroundStyle(Asset.Colors.neutral.color)
                Text(link.url)
                  .fonts(.bodyMiniRegular)
                  .foregroundStyle(Asset.Colors.neutralSubtler.color)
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
      row(L10n.crewLeaderApplicationDate, info.appliedAt.map(CrewFormat.shortDate))
    }
  }

  /// 값이 없는 항목은 그리지 않는다.
  @ViewBuilder
  private func row(_ label: String, _ value: String?) -> some View {
    if let value, !value.isEmpty {
      labeled(label) {
        Text(value)
          .fonts(.bodyMiniRegular)
          .foregroundStyle(Asset.Colors.neutral.color)
          .lineSpacing(4)
          .fixedSize(horizontal: false, vertical: true)
      }
    }
  }

  private func labeled<Content: View>(_ label: String, @ViewBuilder content: () -> Content) -> some View {
    VStack(alignment: .leading, spacing: 6) {
      Text(label)
        .fonts(.bodyMicroMedium)
        .foregroundStyle(Asset.Colors.neutralSubtler.color)
      content()
    }
    .frame(maxWidth: .infinity, alignment: .leading)
  }
}
