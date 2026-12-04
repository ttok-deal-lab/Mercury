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
        VStack(alignment: .leading, spacing: 24) {
          CrewLeaderFormSectionView(title: L10n.crewTemplateName) {
            CrewLeaderTextFieldView(text: nameBinding, placeholder: L10n.crewTemplateNamePlaceholder)
          }

          // 피그마: 편집기 아래 '자동 입력 항목'(13 Regular) 과 칩은 소개 항목에 붙어 있다.
          CrewLeaderFormSectionView(title: L10n.crewLeaderApplyIntro) {
            CrewLeaderIntroEditorView(
              text: $modelData.content,
              placeholder: L10n.crewLeaderApplyIntroPlaceholder,
              maxLength: CrewIntroTemplateEditModelData.contentMaxLength,
              height: 150
            )

            if !modelData.autoFillItems.isEmpty {
              VStack(alignment: .leading, spacing: 10) {
                Text(L10n.crewTemplateAutoFill)
                  .fonts(.bodyMicroRegular)
                  .foregroundStyle(Asset.Colors.neutralSubtler.color)

                CrewFlowLayout(spacing: 8, lineSpacing: 8) {
                  ForEach(modelData.autoFillItems, id: \.self) { item in
                    Button {
                      modelData.insert(item)
                    } label: {
                      Text(item.label)
                        .fonts(.bodyMiniRegular)
                        .foregroundStyle(Asset.Colors.neutral.color)
                        .padding(.horizontal, 14)
                        .frame(height: 34)
                        .overlay {
                          Capsule()
                            .stroke(Asset.Colors.gray150.color, lineWidth: 1)
                        }
                    }
                  }
                }
              }
              .padding(.top, 9)
            }
          }

          CrewLeaderFormSectionView(title: L10n.crewTemplatePreview) {
            Text(modelData.preview.isEmpty ? " " : modelData.preview)
              .fonts(.bodyMediumRegular)
              .foregroundStyle(Asset.Colors.neutral.color)
              .frame(maxWidth: .infinity, alignment: .leading)
              .padding(16)
              .overlay {
                RoundedRectangle(cornerRadius: 12)
                  .stroke(Asset.Colors.gray150.color, lineWidth: 1)
              }
          }

          // 피그마: 미리보기와 대표 설정 사이 전체 폭 구분선
          Rectangle()
            .fill(Asset.Colors.gray150.color)
            .frame(height: 1)
            .padding(.horizontal, -20)
            .padding(.bottom, -4)

          HStack(alignment: .top, spacing: 12) {
            VStack(alignment: .leading, spacing: 4) {
              Text(L10n.crewTemplateMakeRepresentative)
                .fonts(.bodyMediumRegular)
                .foregroundStyle(Asset.Colors.neutral.color)
              Text(L10n.crewTemplateRepresentativeHelp)
                .fonts(.bodyMicroRegular)
                .foregroundStyle(Asset.Colors.neutralSubtler.color)
            }

            Spacer(minLength: 0)

            Toggle("", isOn: $modelData.isRepresentative)
              .labelsHidden()
              .tint(Asset.Colors.primary.color)
              .disabled(modelData.isRepresentativeLocked)
          }
        }
        .padding(.horizontal, 20)
        .padding(.top, 16)
        .padding(.bottom, 20)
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
