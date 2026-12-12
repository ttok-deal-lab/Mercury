//
//  CrewLeaderApplyView.swift
//  Report
//
//  Created by 최수훈 on 10/8/26.
//

import SwiftUI

import AppFoundation
import UIComponent
import Router

/// 크루장 신청 안내 (D1, 피그마 v10)
public struct CrewLeaderApplyView: View {
  @EnvironmentObject private var coordinator: NavigationCoordinator<FeatureRoute>
  
  public init() { }
  
  public var body: some View {
    VStack(spacing: .zero) {
      MercuryNavigationBar() {
        Button {
          coordinator.pop()
        } label: {
          Asset.Images.arrowLeft.image
        }
      }
      
      ScrollView(.vertical) {
        VStack(alignment: .leading, spacing: .zero) {
          Text(L10n.crewLeaderGuideTitle)
            .fonts(.headingSmallBold)
            .foregroundStyle(Asset.Colors.neutralContrast.color)
            .multilineTextAlignment(.leading)
            .padding(.top, 24)
            .padding(.bottom, 32)
          
          VStack(alignment: .leading, spacing: 24) {
            benefitRow(symbol: "creditcard", title: L10n.crewLeaderGuideFeeTitle, description: L10n.crewLeaderGuideFeeDesc)
            benefitRow(symbol: "doc.text", title: L10n.crewLeaderGuideReportTitle, description: L10n.crewLeaderGuideReportDesc)
            benefitRow(symbol: "checkmark", title: L10n.crewLeaderGuideReviewTitle, description: L10n.crewLeaderGuideReviewDesc)
          }
          .padding(.bottom, 24)
        }
        // ScrollView 는 내용이 화면보다 좁으면 가운데에 둔다. 폭을 채워 왼쪽에 붙인다.
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 20)
        
        Rectangle()
          .fill(Asset.Colors.neutralWeak.color)
          .frame(height: 10)
        
        applicationInfo()
          .frame(maxWidth: .infinity, alignment: .leading)
          .padding(.horizontal, 20)
          .padding(.vertical, 24)
      }
      
      CrewBottomButtonBarView {
        CrewButtonView(title: L10n.reportLeaderApplySubmit) {
          coordinator.push(.report(ReportRoute(route: .crewLeaderApplyDetail)))
        }
      }
      .padding(.top, 8)
    }
    .background(Asset.Colors.neutralWhite.color)
    .navigationBarBackButtonHidden()
  }
  
  // MARK: - private method
  
  private func benefitRow(symbol: String, title: String, description: String) -> some View {
    HStack(alignment: .top, spacing: 14) {
      Image(systemName: symbol)
        .font(.system(size: 15, weight: .semibold))
        .foregroundStyle(Asset.Colors.primary.color)
        .frame(width: 40, height: 40)
        .background(Asset.Colors.primaryLight.color)
        .clipShape(Circle())
      
      VStack(alignment: .leading, spacing: 4) {
        Text(title)
          .fonts(.bodyMediumBold)
          .foregroundStyle(Asset.Colors.neutral.color)
        
        Text(description)
          .fonts(.bodyMiniRegular)
          .foregroundStyle(Asset.Colors.neutralSubtler.color)
          .fixedSize(horizontal: false, vertical: true)
      }
    }
  }
  
  /// 필수, 선택 항목은 신청 화면(D2)의 항목 이름 그대로. 나열은 쉼표로 잇는다.
  private func applicationInfo() -> some View {
    VStack(alignment: .leading, spacing: 14) {
      Text(L10n.crewLeaderGuideInfo)
        .fonts(.titleMediumBold)
        .foregroundStyle(Asset.Colors.neutral.color)
        .padding(.bottom, 8)
      
      infoRow(
        label: L10n.crewLeaderGuideRequired,
        lines: [[L10n.crewLeaderApplyName, L10n.crewLeaderApplyRegion, L10n.crewLeaderApplySns, L10n.crewLeaderApplyContact]]
      )
      // 피그마처럼 두 번째 항목 뒤에서 줄을 바꾼다.
      infoRow(
        label: L10n.crewLeaderGuideOptional,
        lines: [
          [L10n.crewLeaderApplyProfileImage, L10n.crewLeaderApplyIntro],
          [L10n.crewLeaderApplyCareer, L10n.crewLeaderApplyCertification, L10n.crewLeaderApplyPortfolio]
        ]
      )
    }
  }
  
  /// lines: 줄마다 쉼표로 잇고, 줄 사이에도 쉼표를 남긴다.
  private func infoRow(label: String, lines: [[String]]) -> some View {
    HStack(alignment: .top, spacing: 16) {
      Text(label)
        .fonts(.bodySmallRegular)
        .foregroundStyle(Asset.Colors.neutralSubtler.color)
        .frame(width: 36, alignment: .leading)
      
      Text(lines.map { $0.joined(separator: ", ") }.joined(separator: ",\n"))
        .fonts(.bodySmallRegular)
        .foregroundStyle(Asset.Colors.neutral.color)
        .fixedSize(horizontal: false, vertical: true)
    }
  }
}
