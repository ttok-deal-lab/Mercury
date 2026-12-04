//
//  CrewIntroPickerSheetView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import UIComponent

/// 소개 불러오기 시트 (E5): 소개 템플릿 / 이전 크루 탭, 카드 하나를 골라 불러오기
struct CrewIntroPickerSheetView: View {
  @Environment(\.dismiss) private var dismiss
  @State private var modelData: CrewIntroPickerModelData

  private let onLoad: (CrewCreateLeaderIntro) -> Void

  init(
    introTemplateUsecase: CrewIntroTemplateUsecasable,
    selected: CrewCreateLeaderIntro?,
    onLoad: @escaping (CrewCreateLeaderIntro) -> Void
  ) {
    _modelData = State(initialValue: CrewIntroPickerModelData(introTemplateUsecase: introTemplateUsecase, selected: selected))
    self.onLoad = onLoad
  }

  var body: some View {
    VStack(spacing: .zero) {
      HStack {
        Text(L10n.crewCreateIntroTitle)
          .fonts(.titleLargeBold)
          .foregroundStyle(Asset.Colors.neutral.color)

        Spacer(minLength: 0)

        Button {
          dismiss()
        } label: {
          Asset.Images.close.image
            .renderingMode(.template)
            .resizable()
            .frame(width: 20, height: 20)
            .foregroundStyle(Asset.Colors.neutral.color)
        }
      }
      .padding(.horizontal, 20)
      .padding(.top, 40)

      tabBar()
        .padding(.top, 16)

      ScrollView(.vertical) {
        LazyVStack(spacing: 12) {
          switch modelData.tab {
          case .template:
            templateList()
          case .previous:
            previousList()
          }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 16)
      }

      CrewBottomButtonBarView {
        CrewButtonView(title: L10n.crewCreateIntroLoad, isEnabled: modelData.selectedIntro != nil) {
          guard let intro = modelData.selectedIntro else { return }
          onLoad(intro)
          dismiss()
        }
      }
      .padding(.top, 8)
    }
    .background(Asset.Colors.neutralWhite.color)
    .loading(modelData.isLoading)
    .alert(error: $modelData.error)
    .presentationDetents([.fraction(0.85), .large])
    .presentationDragIndicator(.visible)
    .task {
      await modelData.onAppear()
    }
  }

  // MARK: - private method

  private func tabBar() -> some View {
    HStack(spacing: 24) {
      ForEach(CrewIntroPickerTabType.allCases, id: \.self) { tab in
        let isSelected = modelData.tab == tab
        Button {
          modelData.tab = tab
        } label: {
          Text(tab.title)
            .fonts(.bodyLargeBold)
            .foregroundStyle(isSelected ? Asset.Colors.primary.color : Asset.Colors.neutralSubtler.color)
            .padding(.vertical, 12)
            .overlay(alignment: .bottom) {
              if isSelected {
                Rectangle()
                  .fill(Asset.Colors.primary.color)
                  .frame(height: 2)
              }
            }
        }
      }
      Spacer(minLength: 0)
    }
    .padding(.horizontal, 20)
    .overlay(alignment: .bottom) {
      Rectangle()
        .fill(Asset.Colors.neutralWeak.color)
        .frame(height: 1)
    }
  }

  @ViewBuilder
  private func templateList() -> some View {
    if modelData.hasLoaded && modelData.templates.isEmpty {
      emptyText(L10n.crewCreateIntroTemplateEmpty)
    }
    ForEach(modelData.templates) { template in
      let isSelected = modelData.selectedTemplateID == template.id
      Button {
        modelData.selectedTemplateID = template.id
      } label: {
        CrewIntroTemplateCardView(template: template, showsFooter: true, isSelected: isSelected) {
          radio(isSelected)
        }
      }
      .buttonStyle(.plain)
    }
  }

  @ViewBuilder
  private func previousList() -> some View {
    if modelData.hasLoaded && modelData.previousIntros.isEmpty {
      emptyText(L10n.crewCreateIntroPreviousEmpty)
    }
    ForEach(modelData.previousIntros) { intro in
      let isSelected = modelData.selectedPreviousID == intro.id
      Button {
        modelData.selectedPreviousID = intro.id
      } label: {
        CrewIntroTemplateCardView(
          title: intro.title,
          content: intro.leaderIntro,
          isRepresentative: false,
          updatedText: intro.scheduleDate.map(CrewFormat.shortDate),
          isSelected: isSelected
        ) {
          radio(isSelected)
        }
      }
      .buttonStyle(.plain)
      .task {
        await modelData.loadNextIfNeeded(current: intro)
      }
    }
  }

  /// 고른 카드는 파란 체크, 아니면 빈 원 (피그마 Radio on/off)
  @ViewBuilder
  private func radio(_ isSelected: Bool) -> some View {
    if isSelected {
      Asset.Images.roundCheck.image
        .resizable()
        .frame(width: 20, height: 20)
    } else {
      Circle()
        .stroke(Asset.Colors.neutralMuted.color, lineWidth: 1)
        .frame(width: 20, height: 20)
    }
  }

  private func emptyText(_ text: String) -> some View {
    Text(text)
      .fonts(.bodySmallMedium)
      .foregroundStyle(Asset.Colors.neutralSubtler.color)
      .frame(maxWidth: .infinity)
      .padding(.vertical, 60)
  }
}
