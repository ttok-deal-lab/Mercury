//
//  CrewApplySheetView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import UIComponent

/// 참가 신청 (B3). 크루 상세의 '참가 신청하기' 에서 아래 시트로 뜬다.
/// 인원을 고르면 참가비 합계가 바뀌고, 신청 결과에 따라 상세가 결제(B4) 또는 참가 확정(B5)으로 보낸다.
struct CrewApplySheetView: View {
  @State private var modelData: CrewApplyModelData

  private let onApplied: (CrewMatchApplication) -> Void
  private let onRejected: (CrewApplyRejectionType) -> Void
  private let onClose: () -> Void

  init(
    schedule: CrewSchedule,
    crewMatchUsecase: CrewMatchUsecasable,
    onApplied: @escaping (CrewMatchApplication) -> Void,
    onRejected: @escaping (CrewApplyRejectionType) -> Void,
    onClose: @escaping () -> Void
  ) {
    self.modelData = CrewApplyModelData(schedule: schedule, crewMatchUsecase: crewMatchUsecase)
    self.onApplied = onApplied
    self.onRejected = onRejected
    self.onClose = onClose
  }

  var body: some View {
    VStack(alignment: .leading, spacing: .zero) {
      header()

      crewSummary()

      Rectangle()
        .fill(Asset.Colors.neutralWeak.color)
        .frame(height: 1)
        .padding(.vertical, 24)

      HStack(spacing: 16) {
        Text(L10n.crewApplyCount)
          .fonts(.bodyMediumRegular)
          .foregroundStyle(Asset.Colors.neutral.color)

        Spacer(minLength: 0)

        stepper()
      }

      HStack(alignment: .firstTextBaseline, spacing: 16) {
        Text(L10n.reportCrewListFee)
          .fonts(.bodyMediumRegular)
          .foregroundStyle(Asset.Colors.neutralSubtler.color)

        Spacer(minLength: 0)

        Text(CrewFormat.fee(modelData.totalFee))
          .fonts(.titleMediumBold)
          .foregroundStyle(Asset.Colors.neutral.color)
      }
      .padding(.top, 24)

      guide()
        .padding(.top, 16)

      CrewButtonView(title: L10n.crewActionApply, isEnabled: !modelData.isApplying) {
        Task { await apply() }
      }
      .padding(.top, 28)
    }
    .padding(.horizontal, 20)
    .padding(.top, 16)
    .dynamicSheet(cornerRadius: 16)
    // 시스템 시트의 반투명 배경이 둘레에 비치지 않게 시트 전체를 흰색으로 칠한다.
    .presentationBackground(Asset.Colors.neutralWhite.color)
    .alert(error: $modelData.error)
  }

  // MARK: - private method

  private func header() -> some View {
    HStack(spacing: 8) {
      Text(L10n.crewApplyTitle)
        .fonts(.titleLargeBold)
        .foregroundStyle(Asset.Colors.neutral.color)

      Spacer(minLength: 0)

      Button(action: onClose) {
        Asset.Images.close.image
          .resizable()
          .frame(width: 24, height: 24)
      }
    }
    .padding(.bottom, 24)
  }

  /// 예) 봉천동 아파트 3곳 같이 임장해요 ↵ 10.25(일) 10:00   크루원 4/10명
  private func crewSummary() -> some View {
    VStack(alignment: .leading, spacing: 4) {
      Text(modelData.schedule.title)
        .fonts(.bodyMediumBold)
        .foregroundStyle(Asset.Colors.neutral.color)
        .lineLimit(1)

      // 정보 구분은 기호 없이 글자 굵기와 간격으로 한다.
      HStack(spacing: 10) {
        if let meetingStartAt = modelData.schedule.meetingStartAt {
          Text(CrewFormat.listDateTime(meetingStartAt))
            .fonts(.bodyMiniMedium)
            .foregroundStyle(Asset.Colors.neutral.color)
        }

        Text(CrewFormat.crewMember(current: modelData.schedule.currentParticipants, capacity: modelData.schedule.maxParticipants))
          .fonts(.bodyMiniRegular)
          .foregroundStyle(Asset.Colors.neutralSubtler.color)
      }
    }
  }

  private func stepper() -> some View {
    HStack(spacing: .zero) {
      // 앱 에셋의 빼기 아이콘은 원 배경이 있어 와이어프레임의 선 기호와 같은 시스템 심볼을 쓴다.
      stepButton(systemName: "minus", isEnabled: modelData.participantCount > 1) {
        modelData.decrease()
      }

      stepperDivider()

      Text("\(modelData.participantCount)")
        .fonts(.bodyMediumBold)
        .foregroundStyle(Asset.Colors.neutral.color)
        .monospacedDigit()
        .frame(width: 44)

      stepperDivider()

      stepButton(systemName: "plus", isEnabled: modelData.participantCount < modelData.maxCount) {
        modelData.increase()
      }
    }
    .frame(height: 44)
    .overlay {
      RoundedRectangle(cornerRadius: 8)
        .stroke(Asset.Colors.neutralMuted.color, lineWidth: 1)
    }
  }

  private func stepButton(systemName: String, isEnabled: Bool, action: @escaping () -> Void) -> some View {
    Button(action: action) {
      Image(systemName: systemName)
        .font(.system(size: 16, weight: .regular))
        .foregroundStyle(isEnabled ? Asset.Colors.neutral.color : Asset.Colors.neutralMuted.color)
        .frame(width: 40, height: 44)
    }
    .disabled(!isEnabled)
  }

  private func stepperDivider() -> some View {
    Rectangle()
      .fill(Asset.Colors.neutralMuted.color)
      .frame(width: 1, height: 28)
  }

  /// 유료는 30분 안에 결제해야 확정되고, 무료는 신청하면 바로 확정된다.
  private func guide() -> some View {
    HStack(spacing: 10) {
      Image(systemName: "clock")
        .font(.system(size: 13, weight: .regular))
        .foregroundStyle(Asset.Colors.neutralSubtler.color)
        .frame(width: 16, height: 16)

      Text(modelData.schedule.cost > 0 ? L10n.crewApplyPayGuide : L10n.crewApplyFreeGuide)
        .fonts(.bodyMiniRegular)
        .foregroundStyle(Asset.Colors.neutralSubtler.color)
    }
    .frame(maxWidth: .infinity, alignment: .leading)
    .padding(.horizontal, 16)
    .padding(.vertical, 12)
    .background(Asset.Colors.neutralLight.color)
    .clipShape(RoundedRectangle(cornerRadius: 8))
  }

  private func apply() async {
    switch await modelData.apply() {
    case .applied(let application):
      onApplied(application)
    case .rejected(let rejection):
      onRejected(rejection)
    case .none:
      break
    }
  }
}
