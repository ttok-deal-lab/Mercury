//
//  CrewIntroTemplateEditView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import AppFoundation
import Domain
import Router
import UIComponent

/// 소개 템플릿 편집 (D6): 이름, 소개(자동 입력 항목), 미리보기, 대표 설정
struct CrewIntroTemplateEditView: View {
  @EnvironmentObject private var coordinator: NavigationCoordinator<FeatureRoute>
  @State private var modelData: CrewIntroTemplateEditModelData

  init(templateID: Int?, introTemplateUsecase: CrewIntroTemplateUsecasable) {
    self.modelData = CrewIntroTemplateEditModelData(templateID: templateID, introTemplateUsecase: introTemplateUsecase)
  }

  var body: some View {
    VStack(spacing: .zero) {
      MercuryNavigationBar(L10n.crewTemplateEditTitle) {
        Button {
          coordinator.pop()
        } label: {
          Asset.Images.arrowLeft.image
        }
      }

      ScrollView(.vertical) {
        VStack(alignment: .leading, spacing: 28) {
          CrewLeaderFormSectionView(title: L10n.crewTemplateName) {
            CrewLeaderTextFieldView(text: nameBinding, placeholder: L10n.crewTemplateNamePlaceholder)
          }

          CrewLeaderFormSectionView(title: L10n.crewLeaderApplyIntro) {
            CrewLeaderIntroEditorView(
              text: $modelData.content,
              placeholder: L10n.crewLeaderApplyIntroPlaceholder,
              maxLength: CrewIntroTemplateEditModelData.contentMaxLength,
              height: 180
            )
          }

          if !modelData.autoFillItems.isEmpty {
            CrewLeaderFormSectionView(title: L10n.crewTemplateAutoFill) {
              CrewFlowLayout(spacing: 8, lineSpacing: 8) {
                ForEach(modelData.autoFillItems, id: \.self) { item in
                  Button {
                    modelData.insert(item)
                  } label: {
                    Text(item.label)
                      .fonts(.bodyMiniMedium)
                      .foregroundStyle(Asset.Colors.neutral.color)
                      .padding(.horizontal, 12)
                      .frame(height: 32)
                      .overlay {
                        Capsule()
                          .stroke(Asset.Colors.gray100BorderDefault.color, lineWidth: 1)
                      }
                  }
                }
              }
            }
          }

          CrewLeaderFormSectionView(title: L10n.crewTemplatePreview) {
            Text(modelData.preview.isEmpty ? " " : modelData.preview)
              .fonts(.bodyMiniRegular)
              .foregroundStyle(Asset.Colors.neutral.color)
              .lineSpacing(4)
              .frame(maxWidth: .infinity, alignment: .leading)
              .padding(16)
              .overlay {
                RoundedRectangle(cornerRadius: 8)
                  .stroke(Asset.Colors.gray100BorderDefault.color, lineWidth: 1)
              }
          }

          VStack(alignment: .leading, spacing: 4) {
            Toggle(isOn: $modelData.isRepresentative) {
              Text(L10n.crewTemplateMakeRepresentative)
                .fonts(.bodySmallMedium)
                .foregroundStyle(Asset.Colors.neutral.color)
            }
            .tint(Asset.Colors.primary.color)
            .disabled(modelData.isRepresentativeLocked)

            Text(L10n.crewTemplateRepresentativeHelp)
              .fonts(.bodyMicroRegular)
              .foregroundStyle(Asset.Colors.neutralSubtler.color)
          }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 20)
      }
      .scrollDismissesKeyboard(.interactively)

      CrewBottomButtonBarView {
        CrewButtonView(title: L10n.crewCommonSave, isEnabled: modelData.isSavable && !modelData.isLoading) {
          Task {
            guard await modelData.save() else { return }
            coordinator.pop()
          }
        }
      }
      .padding(.top, 8)
    }
    .background(Asset.Colors.neutralWhite.color)
    .navigationBarBackButtonHidden()
    .loading(modelData.isLoading)
    .alert(error: $modelData.error)
    .task {
      await modelData.onAppear()
    }
  }

  /// 이름은 20자까지
  private var nameBinding: Binding<String> {
    Binding(
      get: { modelData.name },
      set: { modelData.name = String($0.prefix(CrewIntroTemplateEditModelData.nameMaxLength)) }
    )
  }
}
