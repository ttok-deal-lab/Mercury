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
  /// ⋮ 메뉴를 연 템플릿
  @State private var menuTemplateID: Int?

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
                moreButton(template)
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
    .overlayPreferenceValue(CrewPopupMenuAnchorKey.self) { anchor in
      if let anchor, let template = modelData.templates.first(where: { $0.id == menuTemplateID }) {
        popupMenu(template, anchor: anchor)
      }
    }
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

  private func moreButton(_ template: CrewIntroTemplate) -> some View {
    Button {
      menuTemplateID = menuTemplateID == template.id ? nil : template.id
    } label: {
      Image(systemName: "ellipsis")
        .rotationEffect(.degrees(90))
        .font(.system(size: 14, weight: .semibold))
        .foregroundStyle(Asset.Colors.neutralSubtler.color)
        .frame(width: 24, height: 24)
        .contentShape(Rectangle())
    }
    .anchorPreference(key: CrewPopupMenuAnchorKey.self, value: .bounds) {
      menuTemplateID == template.id ? $0 : nil
    }
  }

  /// 버튼 오른쪽 끝에 맞춰 아래로 연다. 아래 공간이 모자라면 위로 연다. 바깥을 누르면 닫는다.
  private func popupMenu(_ template: CrewIntroTemplate, anchor: Anchor<CGRect>) -> some View {
    GeometryReader { proxy in
      let button = proxy[anchor]
      let items = menuItems(template)
      let height = CrewPopupMenuView.height(itemCount: items.count)
      let fitsBelow = button.maxY + CrewPopupMenuView.gap + height <= proxy.size.height
      ZStack(alignment: .topLeading) {
        Color.clear
          .contentShape(Rectangle())
          .onTapGesture { menuTemplateID = nil }

        CrewPopupMenuView(items: items)
          .offset(
            x: button.maxX - CrewPopupMenuView.width,
            y: fitsBelow ? button.maxY + CrewPopupMenuView.gap : button.minY - CrewPopupMenuView.gap - height
          )
      }
    }
  }

  /// 대표로 설정, 수정, 복제, 삭제. 대표는 이미 대표라 설정이 없고, 서버가 대표 삭제를 막아 삭제도 없다.
  /// 복제는 최대 개수면 서버가 막아 뺀다.
  private func menuItems(_ template: CrewIntroTemplate) -> [(title: String, action: () -> Void)] {
    var items: [(title: String, action: () -> Void)] = []
    if !template.isRepresentative {
      items.append((L10n.crewTemplateSetRepresentative, { Task { await modelData.setRepresentative(template) } }))
    }
    items.append((L10n.crewTemplateEdit, { edit(template.id) }))
    if modelData.canAddMore {
      items.append((L10n.crewTemplateCopy, { Task { await modelData.copy(template) } }))
    }
    if !template.isRepresentative {
      items.append((L10n.crewTemplateDelete, { confirmDelete(template) }))
    }
    return items.map { item in
      (item.title, {
        menuTemplateID = nil
        item.action()
      })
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
