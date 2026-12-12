//
//  CrewMemberReportSubmitView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import AppFoundation
import Domain
import Router
import UIComponent

/// 크루원 보고서 제출 (C6). 대상 1곳, PDF(5MB), 제목, 공개 범위(기본 크루원만), 리워드 안내.
/// 파일 카드와 대상 고르기는 크루장 보고서 등록(E7)과 같은 부품을 쓴다.
struct CrewMemberReportSubmitView: View {
  @EnvironmentObject private var coordinator: NavigationCoordinator<FeatureRoute>
  @State private var modelData: CrewMemberReportSubmitModelData
  @FocusState private var isTitleFocused: Bool

  /// 크루원 보고서 첫 제출 리워드 (정책: 크루당 1회 2,000P)
  private static var rewardPoint: Int { 2_000 }

  init(scheduleID: Int, crewScheduleUsecase: CrewScheduleUsecasable, crewReportUsecase: CrewReportUsecasable) {
    self.modelData = CrewMemberReportSubmitModelData(
      scheduleID: scheduleID,
      crewScheduleUsecase: crewScheduleUsecase,
      crewReportUsecase: crewReportUsecase
    )
  }

  var body: some View {
    VStack(spacing: .zero) {
      MercuryNavigationBar(L10n.crewReportSubmitNav, titleFont: .bodyLargeBold) {
        Button {
          coordinator.pop()
        } label: {
          Asset.Images.arrowLeft.image
        }
      }

      ScrollView(.vertical) {
        VStack(alignment: .leading, spacing: .zero) {
          sectionLabel(L10n.crewReportRegisterTarget)
            .padding(.bottom, 6)
          ForEach(modelData.targets) { target in
            CrewReportTargetRadioRowView(target: target, isSelected: modelData.selectedTargetID == target.id) {
              modelData.select(target)
            }
          }
          if let targetError = modelData.targetError {
            helperText(targetError.message, isError: true)
          }

          sectionLabel(L10n.crewReportRegisterFile)
            .padding(.top, -6)
            .padding(.bottom, 12)
          CrewReportFileCardView(file: modelData.file) { url in
            modelData.pickFile(at: url)
          } onRemove: {
            modelData.removeFile()
          }
          helperText(modelData.fileError?.message ?? L10n.crewLeaderApplyFileRule, isError: modelData.fileError != nil)

          sectionLabel(L10n.reportCrewCreateTitleLabel)
            .padding(.bottom, 12)
          titleField()

          sectionLabel(L10n.crewReportSubmitVisibility)
            .padding(.bottom, 12)
          CrewReportVisibilityPickerView(selection: $modelData.visibility)
          helperText(L10n.crewReportSubmitVisibilityHelp, isError: false)

          rewardGuide()
            .padding(.top, 24)
            .padding(.bottom, 24)
        }
        .padding(.horizontal, 20)
        // 빈 곳을 누르면 제목 입력을 마친다.
        .contentShape(Rectangle())
        .onTapGesture {
          isTitleFocused = false
        }
      }
      .scrollDismissesKeyboard(.interactively)

      CrewBottomButtonBarView {
        CrewButtonView(title: L10n.crewReportSubmitButton, isEnabled: modelData.canSubmit) {
          isTitleFocused = false
          submit()
        }
      }
      .padding(.top, 12)
    }
    .background(Asset.Colors.neutralWhite.color)
    .navigationBarBackButtonHidden()
    .loading(modelData.isLoading || modelData.isUploading)
    .alert(error: $modelData.error)
    .task {
      await modelData.load()
      #if DEBUG
      modelData.applyDebugPresetIfNeeded()
      #endif
    }
  }

  // MARK: - private method

  private func sectionLabel(_ title: String) -> some View {
    Text(title)
      .fonts(.bodyMiniBold)
      .foregroundStyle(Asset.Colors.neutral.color)
      .padding(.top, 24)
  }

  private func helperText(_ text: String, isError: Bool) -> some View {
    Text(text)
      .fonts(.bodyMicroRegular)
      .foregroundStyle(isError ? Asset.Colors.critical.color : Asset.Colors.neutralSubtler.color)
      .padding(.top, 8)
  }

  private func titleField() -> some View {
    TextField(L10n.crewReportRegisterTitlePlaceholder, text: $modelData.title)
      .focused($isTitleFocused)
      .fonts(.bodyMediumRegular)
      .foregroundStyle(Asset.Colors.neutral.color)
      .padding(.horizontal, 16)
      .frame(height: 46)
      .background(Asset.Colors.neutralLight.color)
      .clipShape(RoundedRectangle(cornerRadius: 10))
  }

  /// 예) 보고서를 제출하면 2,000P가 적립돼요. ↵ 적립은 크루당 1회예요.
  private func rewardGuide() -> some View {
    HStack(alignment: .top, spacing: 10) {
      Image(systemName: "p.circle")
        .font(.system(size: 12, weight: .regular))
        .foregroundStyle(Asset.Colors.primary.color)
        .frame(width: 16, height: 18)

      // 적립 금액 줄은 진하게, 횟수 안내는 흐리게 (피그마 C6)
      VStack(alignment: .leading, spacing: 5) {
        Text(L10n.crewMycrewRewardPending(CrewFormat.point(Self.rewardPoint)))
          .foregroundStyle(Asset.Colors.neutral.color)

        Text(L10n.crewReportSubmitRewardOnce)
          .foregroundStyle(Asset.Colors.neutralSubtler.color)
      }
      .fonts(.bodyMiniRegular)
      .fixedSize(horizontal: false, vertical: true)

      Spacer(minLength: 0)
    }
    .padding(.horizontal, 16)
    .padding(.vertical, 12)
    .background(Asset.Colors.neutralLight.color)
    .clipShape(RoundedRectangle(cornerRadius: 8))
  }

  private func submit() {
    Task {
      do {
        guard try await modelData.submit() else { return }
        MercuryToast.shared.present(title: L10n.crewReportSubmitDone, toastType: .common)
        // 돌아가면 상세가 다시 받아 제출 후 상태(C5-1)가 된다.
        coordinator.pop()
      } catch let error as CrewServerError where error.code == .reportAlreadyExists {
        CrewAlert.confirm(title: L10n.crewReportSubmitErrorExistsTitle, description: L10n.crewReportSubmitErrorExists) {
          coordinator.pop()
        }
      } catch {
        modelData.error = error.toMercuryError() ?? MercuryError(.unknown)
      }
    }
  }
}
