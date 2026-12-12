//
//  CrewLeaderReportRegisterView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import AppFoundation
import Domain
import Router
import UIComponent

/// 크루장 보고서 등록 (E7): 대상 1곳, PDF 5MB, 제목, 소개 300자, 고정 판매 가격 안내
struct CrewLeaderReportRegisterView: View {
  @EnvironmentObject private var coordinator: NavigationCoordinator<FeatureRoute>
  @State private var modelData: CrewLeaderReportRegisterModelData

  init(scheduleID: Int, crewScheduleUsecase: CrewScheduleUsecasable, crewReportUsecase: CrewReportUsecasable) {
    self.modelData = CrewLeaderReportRegisterModelData(
      scheduleID: scheduleID,
      crewScheduleUsecase: crewScheduleUsecase,
      crewReportUsecase: crewReportUsecase
    )
  }

  var body: some View {
    VStack(spacing: 0) {
      MercuryNavigationBar(L10n.crewReportRegisterNav) {
        Button {
          coordinator.pop()
        } label: {
          Asset.Images.arrowLeft.image
        }
      }

      ScrollView {
        VStack(alignment: .leading, spacing: 0) {
          if let meetingStartAt = modelData.schedule?.meetingStartAt {
            completedNotice(meetingStartAt)
              .padding(.top, 16)
          }

          sectionLabel(L10n.crewReportRegisterTarget)
            .padding(.bottom, 6)
          ForEach(modelData.targets) { target in
            CrewReportTargetRadioRowView(target: target, isSelected: modelData.selectedTargetID == target.id) {
              modelData.selectedTargetID = target.id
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

          introLabel()
            .padding(.bottom, 12)
          introEditor()
          helperText(L10n.crewReportRegisterIntroHelp, isError: false)

          sectionLabel(L10n.crewReportRegisterPrice)
            .padding(.bottom, 12)
          CrewReportPriceGuideView()
            .padding(.bottom, 24)
        }
        .padding(.horizontal, 20)
      }
      .scrollDismissesKeyboard(.interactively)

      submitButton()
        .padding(.horizontal, 20)
        .padding(.bottom, 20)
    }
    .background(.white)
    .navigationBarBackButtonHidden()
    .alert(error: $modelData.error)
    .task {
      await modelData.load()
      #if DEBUG
      modelData.applyDebugPresetIfNeeded()
      #endif
    }
  }

  // MARK: - private method

  private func completedNotice(_ date: Date) -> some View {
    HStack(spacing: 10) {
      Image(systemName: "checkmark")
        .font(.system(size: 12, weight: .semibold))
        .foregroundStyle(Asset.Colors.primary.color)
        .frame(width: 14, height: 14)
      Text(L10n.crewReportRegisterCompleted(CrewFormat.shortDate(date)))
        .fonts(.bodyMiniRegular)
        .foregroundStyle(Asset.Colors.neutral.color)
      Spacer(minLength: 0)
    }
    .padding(.horizontal, 20)
    .frame(height: 42)
    .background(Asset.Colors.neutralLight.color)
    .clipShape(RoundedRectangle(cornerRadius: 8))
  }

  private func sectionLabel(_ title: String) -> some View {
    Text(title)
      .fonts(.bodyMiniBold)
      .foregroundStyle(Asset.Colors.neutral.color)
      .padding(.top, 24)
  }

  /// 라벨 '소개' 뒤 '(선택)' 은 한 단계 연하게 (입력 규칙: 선택 항목만 '(선택)')
  private func introLabel() -> some View {
    (Text(L10n.crewLeaderApplyIntro + " ").foregroundStyle(Asset.Colors.neutral.color)
      + Text(L10n.crewLeaderApplyOptional).foregroundStyle(Asset.Colors.neutralSubtle.color))
      .fonts(.bodyMiniBold)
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
      .fonts(.bodyMediumRegular)
      .foregroundStyle(Asset.Colors.neutral.color)
      .padding(.horizontal, 16)
      .frame(height: 46)
      .background(Asset.Colors.neutralLight.color)
      .clipShape(RoundedRectangle(cornerRadius: 10))
  }

  private func introEditor() -> some View {
    ZStack(alignment: .topLeading) {
      if modelData.intro.isEmpty {
        Text(L10n.crewReportRegisterIntroPlaceholder)
          .fonts(.bodyMediumRegular)
          .foregroundStyle(Asset.Colors.neutralSubtle.color)
          .padding(.top, 8)
          .padding(.leading, 5)
          .allowsHitTesting(false)
      }
      TextEditor(text: $modelData.intro)
        .fonts(.bodyMediumRegular)
        .foregroundStyle(Asset.Colors.neutral.color)
        .scrollContentBackground(.hidden)
    }
    .padding(.horizontal, 11)
    .padding(.top, 8)
    .padding(.bottom, 30)
    .frame(height: 116)
    .background(Asset.Colors.neutralLight.color)
    .overlay(alignment: .bottomTrailing) {
      Text("\(modelData.intro.count)/\(CrewLeaderReportRegisterModelData.introLimit)")
        .fonts(.bodyMicroRegular)
        .foregroundStyle(Asset.Colors.neutralSubtle.color)
        .padding(.trailing, 16)
        .padding(.bottom, 12)
    }
    .clipShape(RoundedRectangle(cornerRadius: 12))
  }

  private func submitButton() -> some View {
    Button(action: submit) {
      Text(L10n.crewReportRegisterSubmit)
        .fonts(.bodyLargeBold)
        .foregroundStyle(modelData.canSubmit ? Asset.Colors.neutralWhite.color : Asset.Colors.neutralSubtle.color)
        .frame(maxWidth: .infinity)
        .frame(height: 56)
        .background(modelData.canSubmit ? Asset.Colors.primary.color : Asset.Colors.neutralWeak.color)
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
    .buttonStyle(.plain)
    .disabled(!modelData.canSubmit)
  }

  private func submit() {
    Task {
      do {
        guard let reportID = try await modelData.submit() else { return }
        MercuryToast.shared.present(title: L10n.crewReportRegisterDone, toastType: .common)
        // 등록 화면은 돌아올 일이 없어 판매 현황(C7-2)으로 바꿔 끼운다.
        coordinator.pop()
        coordinator.push(.report(ReportRoute(route: .crewLeaderReport(scheduleID: modelData.scheduleID, reportID: reportID))))
      } catch let error as CrewServerError where error.code == .reportAlreadyExists {
        MercuryAlert.shared.present(
          type: .confirmable(
            information: AlertConfirmInformation(
              title: L10n.crewReportRegisterErrorExistsTitle,
              description: L10n.crewReportRegisterErrorExists,
              confirmButtonTitle: L10n.commonConfirm,
              onConfirm: { }
            )
          )
        )
      } catch {
        modelData.error = error.toMercuryError() ?? MercuryError(.unknown)
      }
    }
  }
}
