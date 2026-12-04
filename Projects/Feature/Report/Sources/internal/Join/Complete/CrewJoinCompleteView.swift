//
//  CrewJoinCompleteView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import AppFoundation
import Domain
import Router
import UIComponent

/// 참가 확정 (B5). 결제 완료(B4), 포인트로 전액(B4-1), 무료 크루 참가 신청(B3) 뒤에 온다.
struct CrewJoinCompleteView: View {
  @EnvironmentObject private var coordinator: NavigationCoordinator<FeatureRoute>
  @State private var modelData: CrewJoinCompleteModelData

  init(
    scheduleID: Int,
    orderID: Int?,
    crewScheduleUsecase: CrewScheduleUsecasable,
    crewOrderUsecase: CrewOrderUsecasable
  ) {
    self.modelData = CrewJoinCompleteModelData(
      scheduleID: scheduleID,
      orderID: orderID,
      crewScheduleUsecase: crewScheduleUsecase,
      crewOrderUsecase: crewOrderUsecase
    )
  }

  var body: some View {
    VStack(spacing: .zero) {
      ScrollView(.vertical) {
        VStack(spacing: .zero) {
          Asset.Images.successBlue.image
            .resizable()
            .frame(width: 48, height: 48)
            .padding(.top, 72)
            .padding(.bottom, 16)

          Text(L10n.crewJoinDoneTitle)
            .fonts(.titleLargeBold)
            .foregroundStyle(Asset.Colors.neutral.color)
            .padding(.bottom, 6)

          Text(L10n.crewJoinDoneDesc)
            .fonts(.bodyMiniRegular)
            .foregroundStyle(Asset.Colors.neutralSubtler.color)
            .multilineTextAlignment(.center)
            .padding(.bottom, 28)

          if let schedule = modelData.schedule {
            paymentBox(schedule)
          }
        }
        .padding(.horizontal, 20)
      }

      CrewBottomButtonBarView {
        if let shareURL = modelData.shareURL {
          ShareLink(item: shareURL, message: Text(modelData.schedule?.title ?? "")) {
            Text(L10n.crewJoinShare)
              .fonts(CrewButtonSizeType.large.font)
              .foregroundStyle(CrewButtonStyleType.secondary.textColor)
              .frame(maxWidth: .infinity, minHeight: CrewButtonSizeType.large.height)
              .background(CrewButtonStyleType.secondary.backgroundColor)
              .clipShape(RoundedRectangle(cornerRadius: CrewButtonSizeType.large.cornerRadius))
          }
        }

        CrewButtonView(title: L10n.crewJoinMyCrew) {
          // 내 크루(C2-1) 화면이 생기기 전까지는 탭 처음 화면으로 돌아간다.
          coordinator.popToRoot()
        }
      }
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

  /// 결제 금액과 크루원 n/정원, 그 아래 크루, 임장일, 결제수단, 포인트 사용
  private func paymentBox(_ schedule: CrewSchedule) -> some View {
    VStack(spacing: .zero) {
      VStack(alignment: .trailing, spacing: 4) {
        HStack(alignment: .firstTextBaseline, spacing: 16) {
          Text(L10n.crewPayAmount)
            .fonts(.bodySmallMedium)
            .foregroundStyle(Asset.Colors.neutralSubtler.color)

          Spacer(minLength: 0)

          Text(modelData.paidAmountText)
            .fonts(.titleMediumBold)
            .foregroundStyle(Asset.Colors.neutral.color)
        }

        crewMemberText(schedule)
          .fonts(.bodyMicroMedium)
      }
      .padding(16)

      VStack(spacing: 12) {
        row(label: L10n.crewJoinCrew, value: schedule.title)

        if let meetingStartAt = schedule.meetingStartAt {
          row(label: L10n.reportCrewListVisitDate, value: CrewFormat.detailDateTime(meetingStartAt), isEmphasized: true)
        }

        if let paymentMethodLabel = modelData.paymentMethodLabel {
          row(label: L10n.crewJoinMethod, value: paymentMethodLabel)
        }

        if modelData.usedPoint > 0 {
          row(label: L10n.crewPayPointUsed, value: CrewFormat.point(modelData.usedPoint))
        }
      }
      .padding(16)
      .background(Asset.Colors.neutralLight.color)
    }
    .clipShape(RoundedRectangle(cornerRadius: 8))
    .overlay {
      RoundedRectangle(cornerRadius: 8)
        .stroke(Asset.Colors.neutralWeak.color, lineWidth: 1)
    }
  }

  /// 예) 크루원 5/10명, 값 부분만 primary
  private func crewMemberText(_ schedule: CrewSchedule) -> Text {
    let text = CrewFormat.crewMember(current: schedule.currentParticipants, capacity: schedule.maxParticipants)
    let value = CrewFormat.seat(current: schedule.currentParticipants, capacity: schedule.maxParticipants)
    guard let range = text.range(of: value) else {
      return Text(text).foregroundStyle(Asset.Colors.neutralSubtler.color)
    }
    return Text(text[..<range.lowerBound]).foregroundStyle(Asset.Colors.neutralSubtler.color)
      + Text(text[range]).foregroundStyle(Asset.Colors.primary.color)
      + Text(text[range.upperBound...]).foregroundStyle(Asset.Colors.neutralSubtler.color)
  }

  private func row(label: String, value: String, isEmphasized: Bool = false) -> some View {
    HStack(alignment: .firstTextBaseline, spacing: 16) {
      Text(label)
        .fonts(.bodySmallMedium)
        .foregroundStyle(Asset.Colors.neutralSubtler.color)

      Spacer(minLength: 0)

      Text(value)
        .fonts(isEmphasized ? .bodySmallBold : .bodySmallRegular)
        .foregroundStyle(isEmphasized ? Asset.Colors.neutral.color : Asset.Colors.neutralSubtler.color)
        .lineLimit(1)
    }
  }
}
