//
//  CrewLeaderApplyDetailView.swift
//  Report
//
//  Created by 최수훈 on 10/9/26.
//

import SwiftUI

import AppFoundation
import Domain
import UIComponent
import Router

/// 크루장 신청 (D2) 과 크루장 프로필 수정 (D7). 피그마 v10
struct CrewLeaderApplyDetailView: View {
  @EnvironmentObject private var coordinator: NavigationCoordinator<FeatureRoute>
  @State private var modelData: CrewLeaderApplyDetailModelData
  @FocusState private var focusedField: CrewLeaderApplyFieldType?
  
  init(
    mode: CrewLeaderFormModeType = .apply,
    crewLeaderUsecase: CrewLeaderUsecasable,
    auctionSearchFilterUsecase: AuctionSearchFilterUsecasable,
    introTemplateUsecase: CrewIntroTemplateUsecasable? = nil
  ) {
    self.modelData = CrewLeaderApplyDetailModelData(
      mode: mode,
      crewLeaderUsecase: crewLeaderUsecase,
      auctionSearchFilterUsecase: auctionSearchFilterUsecase,
      introTemplateUsecase: introTemplateUsecase
    )
  }
  
  var body: some View {
    VStack(spacing: .zero) {
      MercuryNavigationBar(modelData.mode == .apply ? L10n.crewLeaderApplyTitle : L10n.reportLeaderCenterEditProfile) {
        Button {
          coordinator.pop()
        } label: {
          Asset.Images.arrowLeft.image
        }
      }
      
      ScrollView(.vertical) {
        VStack(alignment: .leading, spacing: 24) {
          CrewLeaderFormSectionView(title: L10n.crewLeaderApplyProfileImage, isOptional: true) {
            CrewLeaderProfileImagePickerView(
              imageData: $modelData.profileImageData,
              existingURL: modelData.existingProfileImageURL
            )
          }
          
          CrewLeaderFormSectionView(title: L10n.crewLeaderApplyName) {
            CrewLeaderTextFieldView(text: $modelData.leaderName, placeholder: L10n.crewLeaderApplyNamePlaceholder)
              .formFocusField($focusedField, equals: .name)
          }
          
          CrewLeaderFormSectionView(title: L10n.crewLeaderApplyRegion) {
            CrewLeaderRegionChipsView(
              selections: modelData.regionSelections,
              onRemove: { modelData.removeRegion($0) },
              onAdd: {
                focusedField = nil
                Task { await modelData.beginRegionEdit() }
              }
            )
          }
          
          if modelData.mode == .apply {
            CrewLeaderFormSectionView(
              title: L10n.crewLeaderApplyIntro,
              isOptional: true,
              helpTexts: [L10n.crewLeaderApplyIntroHelp]
            ) {
              CrewLeaderIntroEditorView(
                text: $modelData.introduction,
                placeholder: L10n.crewLeaderApplyIntroPlaceholder,
                maxLength: CrewLeaderApplyDetailModelData.introMaxLength,
                height: 138
              )
              .formFocusField($focusedField, equals: .introduction)
            }
          } else {
            // 소개는 대표 소개 템플릿이 크루장 프로필 소개가 된다. 고치려면 소개 템플릿으로 간다.
            CrewLeaderFormSectionView(title: L10n.crewLeaderApplyIntro, helpTexts: [L10n.crewLeaderEditIntroHelp]) {
              if let template = modelData.representativeTemplate {
                Button {
                  coordinator.push(.report(ReportRoute(route: .crewIntroTemplates)))
                } label: {
                  CrewIntroTemplateCardView(template: template) {
                    Asset.Images.arrowRightNoShaft.image
                      .renderingMode(.template)
                      .resizable()
                      .scaledToFit()
                      .frame(width: 16, height: 16)
                      .foregroundStyle(Asset.Colors.neutralSubtle.color)
                  }
                }
              }
            }
          }
          
          CrewLeaderFormSectionView(title: L10n.crewLeaderApplySns, trailingText: L10n.crewLeaderApplySnsMax) {
            CrewLeaderLinkListView(
              links: $modelData.links,
              focusedField: $focusedField,
              invalidLinkIDs: modelData.invalidLinkIDs,
              onAdd: { modelData.addLink() },
              onRemove: { modelData.removeLink(id: $0) }
            )
          }
          
          CrewLeaderFormSectionView(title: L10n.crewLeaderApplyContact, helpTexts: [L10n.crewLeaderApplyContactHelp]) {
            CrewLeaderTextFieldView(
              text: $modelData.contact,
              placeholder: L10n.reportLeaderProfileContactPlaceholder,
              isPhoneNumber: true
            )
            .formFocusField($focusedField, equals: .contact)
          }
          
          CrewLeaderFormSectionView(title: L10n.crewLeaderApplyCareer, isOptional: true) {
            careerField()
          }
          
          CrewLeaderFormSectionView(title: L10n.crewLeaderApplyCertification, isOptional: true) {
            CrewLeaderTextFieldView(
              text: $modelData.certification,
              placeholder: L10n.crewLeaderApplyCertificationPlaceholder
            )
            .formFocusField($focusedField, equals: .certification)
          }
          
          CrewLeaderFormSectionView(
            title: L10n.crewLeaderApplyPortfolio,
            isOptional: true,
            helpTexts: [L10n.crewLeaderApplyPortfolioHelp, L10n.crewLeaderApplyFileRule]
          ) {
            CrewLeaderReportFilePickerView(
              fileURL: $modelData.portfolioURL,
              existingFileName: modelData.existingPortfolioFileName
            )
          }
        }
        .padding(.horizontal, 20)
        .padding(.top, 16)
        .padding(.bottom, 24)
      }
      .scrollDismissesKeyboard(.interactively)
      .formFocusNavigation($focusedField, order: focusOrder)
      
      CrewBottomButtonBarView {
        CrewButtonView(
          title: modelData.mode == .apply ? L10n.crewLeaderApplySubmit : L10n.crewCommonSave,
          isEnabled: modelData.isSubmittable && !modelData.isLoading
        ) {
          focusedField = nil
          Task {
            guard await modelData.submit() else { return }
            if modelData.mode == .edit {
              coordinator.pop()
            } else {
              // 완료 화면에서 뒤로가기로 폼에 돌아오지 않도록 스택을 완료 화면 하나로 교체한다.
              coordinator.replaceStack(with: .report(ReportRoute(route: .crewLeaderApplyComplete)))
            }
          }
        }
      }
    }
    .background(Asset.Colors.neutralWhite.color)
    .loading(modelData.isLoading)
    .alert(error: $modelData.error)
    .navigationBarBackButtonHidden()
    .task {
      await modelData.onAppear()
    }
    .sheet(isPresented: $modelData.isRegionSheetPresented) {
      ReportCrewRegionSheetView(
        regions: modelData.regions.map(\.selectItem),
        focusedRegionID: modelData.focusedRegionID,
        selections: modelData.regionDraft,
        applyTitle: L10n.crewLeaderApplyRegionDone,
        onFocusRegion: { modelData.focusRegion(id: $0) },
        onToggle: { modelData.toggleRegion($0) },
        onReset: { modelData.resetRegionDraft() },
        onApply: { modelData.applyRegion() }
      )
    }
  }
  
  // MARK: - private method
  
  private var focusOrder: [CrewLeaderApplyFieldType] {
    [.name, .introduction] + modelData.links.map { .link($0.id) } + [.contact, .career, .certification]
  }
  
  /// 숫자 칸 + 오른쪽 '년'
  private func careerField() -> some View {
    HStack(spacing: 8) {
      ZStack(alignment: .leading) {
        if modelData.career.isEmpty {
          Text(L10n.reportLeaderProfileCareerYearsPlaceholder)
            .fonts(.bodyMediumRegular)
            .foregroundStyle(Asset.Colors.neutralSubtle.color)
            .lineLimit(1)
        }
        TextField("", text: Binding(get: { modelData.career }, set: { modelData.updateCareer($0) }))
          .fonts(.bodyMediumRegular)
          .foregroundStyle(Asset.Colors.neutral.color)
          .keyboardType(.numberPad)
          .formFocusField($focusedField, equals: .career)
      }
      
      Text(L10n.crewLeaderApplyCareerUnit)
        .fonts(.bodyMediumRegular)
        .foregroundStyle(Asset.Colors.neutralSubtler.color)
    }
    .padding(.horizontal, 16)
    .frame(height: 46)
    .background(Asset.Colors.neutralLight.color)
    .clipShape(RoundedRectangle(cornerRadius: 10))
  }
}
