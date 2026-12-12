//
//  CrewReviewFormView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import AppFoundation
import Domain
import Router
import UIComponent

/// 임장 리뷰 작성(C9), 수정(C9-1). 별점 0.5 단위, 내용 1~500자, 공개 범위(공개, 나만 보기).
/// 수정은 쓴 값으로 채워 열고, 신고로 숨겨진 리뷰는 고칠 수 없다고 알린 뒤 닫는다.
struct CrewReviewFormView: View {
  @EnvironmentObject private var coordinator: NavigationCoordinator<FeatureRoute>
  @State private var modelData: CrewReviewFormModelData
  @FocusState private var isContentFocused: Bool

  init(
    scheduleID: Int,
    mode: CrewReviewFormModeType,
    crewScheduleUsecase: CrewScheduleUsecasable,
    reviewUsecase: CrewReviewUsecasable
  ) {
    self.modelData = CrewReviewFormModelData(
      scheduleID: scheduleID,
      mode: mode,
      crewScheduleUsecase: crewScheduleUsecase,
      reviewUsecase: reviewUsecase
    )
  }

  var body: some View {
    VStack(spacing: .zero) {
      MercuryNavigationBar(L10n.crewReviewFormTitle) {
        Button {
          coordinator.pop()
        } label: {
          Asset.Images.arrowLeft.image
        }
      }

      if let schedule = modelData.schedule {
        ScrollView(.vertical) {
          form(schedule: schedule)
            // 입력 칸 밖을 누르면 키보드를 내린다. 버튼과 별점은 자기 동작을 먼저 받는다.
            .contentShape(Rectangle())
            .onTapGesture {
              isContentFocused = false
            }
        }
        .scrollDismissesKeyboard(.interactively)

        CrewBottomButtonBarView {
          CrewButtonView(title: modelData.buttonTitle, isEnabled: modelData.canSubmit) {
            isContentFocused = false
            Task {
              if await modelData.submit() {
                coordinator.pop()
              }
            }
          }
        }
      } else {
        Spacer(minLength: 0)
      }
    }
    .background(Asset.Colors.neutralWhite.color)
    .navigationBarBackButtonHidden()
    .loading(modelData.isLoading)
    .alert(error: $modelData.error) {
      // 처음부터 불러오지 못했으면 보여줄 내용이 없어 화면을 닫는다.
      if modelData.schedule == nil {
        coordinator.pop()
      }
    }
    .onChange(of: modelData.isHidden) { _, isHidden in
      if isHidden {
        presentHiddenReviewAlert()
      }
    }
    .task {
      await modelData.onAppear()
    }
  }

  // MARK: - private method

  private func form(schedule: CrewSchedule) -> some View {
    VStack(alignment: .leading, spacing: .zero) {
      CrewReviewCrewHeaderView(schedule: schedule)
        .padding(.top, 16)

      Rectangle()
        .fill(Asset.Colors.gray150.color)
        .frame(height: 1)
        .padding(.top, 16)

      ratingSection()
        .padding(.top, 31)

      label(L10n.crewReviewFormLabelContent)
        .padding(.top, 26)

      contentField()
        .padding(.top, 12)

      label(L10n.crewReviewFormLabelVisibility)
        .padding(.top, 24)

      HStack(spacing: 5) {
        ForEach(CrewReviewVisibilityType.selectableCases, id: \.self) { visibility in
          CrewReviewVisibilityOptionView(title: visibility.title, isSelected: modelData.visibility == visibility) {
            modelData.visibility = visibility
          }
        }
      }
      .padding(.top, 13)
      .disabled(modelData.isHidden)
    }
    .padding(.horizontal, 20)
    .padding(.bottom, 32)
  }

  /// 임장은 어땠나요? + 별 5개 + 점수
  private func ratingSection() -> some View {
    VStack(spacing: 18) {
      Text(L10n.crewReviewFormQuestion)
        .fonts(.titleLargeBold)
        .foregroundStyle(Asset.Colors.neutral.color)

      VStack(spacing: 6) {
        CrewReviewStarPickerView(rating: modelData.rating, isEnabled: !modelData.isHidden) { rating in
          modelData.setRating(rating)
        }

        Text(String(format: "%.1f", modelData.rating))
          .fonts(.titleMediumBold)
          .foregroundStyle(modelData.rating > 0 ? Asset.Colors.neutral.color : Asset.Colors.neutralMuted.color)
          .monospacedDigit()
      }
    }
    .frame(maxWidth: .infinity)
  }

  /// 피그마 안내 글의 쉼표는 시트에 넣을 수 없어 키를 나눠 잇는다.
  private var contentPlaceholder: String {
    "\(L10n.crewReviewFormPlaceholderMethod), \(L10n.crewReviewFormPlaceholderAnalysis)\n\(L10n.crewReviewFormPlaceholderGuide)"
  }

  private func contentField() -> some View {
    VStack(alignment: .trailing, spacing: 8) {
      TextField(
        "",
        text: $modelData.content,
        prompt: Text(contentPlaceholder).foregroundStyle(Asset.Colors.neutralSubtle.color),
        axis: .vertical
      )
      .fonts(.bodyMediumMedium)
      .foregroundStyle(Asset.Colors.neutral.color)
      .lineLimit(4, reservesSpace: true)
      .focused($isContentFocused)
      .disabled(modelData.isHidden)
      .frame(maxWidth: .infinity, alignment: .topLeading)
      .onChange(of: modelData.content) {
        modelData.limitContent()
      }

      Text("\(modelData.content.count)/\(CrewReviewFormModelData.contentLimit)")
        .fonts(.bodyMicroMedium)
        .foregroundStyle(Asset.Colors.neutralSubtle.color)
    }
    .padding(.horizontal, 16)
    .padding(.vertical, 12)
    .background(Asset.Colors.neutralLight.color)
    .clipShape(RoundedRectangle(cornerRadius: 12))
    .overlay {
      if isContentFocused {
        RoundedRectangle(cornerRadius: 12)
          .stroke(Asset.Colors.primary.color, lineWidth: 1)
      }
    }
  }

  private func label(_ title: String) -> some View {
    Text(title)
      .fonts(.bodyMiniBold)
      .foregroundStyle(Asset.Colors.neutral.color)
  }

  private func presentHiddenReviewAlert() {
    MercuryAlert.shared.present(
      type: .confirmable(
        information: AlertConfirmInformation(
          title: L10n.crewReviewFormHiddenTitle,
          description: L10n.crewReviewFormHiddenDesc,
          confirmButtonTitle: L10n.commonConfirm,
          onConfirm: {
            coordinator.pop()
          }
        )
      )
    )
  }
}
