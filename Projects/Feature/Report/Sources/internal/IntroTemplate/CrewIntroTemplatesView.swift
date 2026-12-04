//
//  CrewIntroTemplatesView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import AppFoundation
import Domain
import Router
import UIComponent

/// 소개 템플릿 관리 (D5). 대표 템플릿이 크루장 프로필 소개가 된다.
struct CrewIntroTemplatesView: View {
  @EnvironmentObject private var coordinator: NavigationCoordinator<FeatureRoute>
  @State private var modelData: CrewIntroTemplatesModelData

  init(introTemplateUsecase: CrewIntroTemplateUsecasable) {
    self.modelData = CrewIntroTemplatesModelData(introTemplateUsecase: introTemplateUsecase)
  }

  var body: some View {
    VStack(spacing: .zero) {
      MercuryNavigationBar(L10n.reportLeaderCenterTemplate) {
        Button {
          coordinator.pop()
        } label: {
          Asset.Images.arrowLeft.image
        }
      }

      ScrollView(.vertical) {
        VStack(alignment: .leading, spacing: 12) {
          // 쉼표가 든 안내라 두 키를 이어 붙인다.
          Text([L10n.crewTemplateGuideLoad, L10n.crewTemplateGuideMax(modelData.list?.maxCount ?? 5)].joined(separator: ",\n"))
            .fonts(.bodyMiniRegular)
            .foregroundStyle(Asset.Colors.neutralSubtler.color)
            .padding(.bottom, 8)

          ForEach(modelData.templates) { template in
            Button {
              edit(template.id)
            } label: {
              CrewIntroTemplateCardView(template: template, showsFooter: true) {
                menu(template)
              }
            }
          }
        }
        .padding(.horizontal, 20)
        .padding(.top, 16)
        .padding(.bottom, 20)
      }

      CrewBottomButtonBarView {
        CrewButtonView(title: L10n.crewTemplateNew, isEnabled: modelData.canAddMore) {
          edit(nil)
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

  // MARK: - private method

  private func edit(_ templateID: Int?) {
    coordinator.push(.report(ReportRoute(route: .crewIntroTemplateEdit(templateID: templateID))))
  }

  /// ⋯ 메뉴: 대표로 설정, 수정, 복제, 삭제. 대표는 삭제할 수 없다.
  private func menu(_ template: CrewIntroTemplate) -> some View {
    Menu {
      if !template.isRepresentative {
        Button(L10n.crewTemplateSetRepresentative) {
          Task { await modelData.setRepresentative(template) }
        }
      }
      Button(L10n.crewTemplateEdit) {
        edit(template.id)
      }
      if modelData.canAddMore {
        Button(L10n.crewTemplateCopy) {
          Task { await modelData.copy(template) }
        }
      }
      if !template.isRepresentative {
        Button(L10n.crewTemplateDelete, role: .destructive) {
          confirmDelete(template)
        }
      }
    } label: {
      Image(systemName: "ellipsis")
        .rotationEffect(.degrees(90))
        .font(.system(size: 14, weight: .semibold))
        .foregroundStyle(Asset.Colors.neutralSubtler.color)
        .frame(width: 24, height: 24)
    }
  }

  private func confirmDelete(_ template: CrewIntroTemplate) {
    MercuryAlert.shared.present(
      type: .cancallable(
        information: AlertCancellableInformation(
          title: L10n.crewTemplateDeleteTitle,
          description: L10n.crewTemplateDeleteDesc,
          confirmButtonTitle: L10n.crewTemplateDelete,
          cancelButtonTitle: L10n.commonClose,
          onConfirm: {
            Task { await modelData.delete(template) }
          },
          onCancel: { }
        )
      )
    )
  }
}
