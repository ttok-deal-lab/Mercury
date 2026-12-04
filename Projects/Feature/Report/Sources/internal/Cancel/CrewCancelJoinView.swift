//
//  CrewCancelJoinView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import AppFoundation
import Domain
import Router
import UIComponent

/// 참가 취소 (C4-1). 환불 예정 금액과 결제 내역은 미리보기 응답을 그대로 보여주고, 확인 팝업(C4-2) 뒤 취소한다.
struct CrewCancelJoinView: View {
  @EnvironmentObject private var coordinator: NavigationCoordinator<FeatureRoute>
  @State private var modelData: CrewCancelJoinModelData
  @FocusState private var isNoteFocused: Bool

  /// 취소를 마치면 이 화면을 빼고 갈 화면 (내 크루 취소/환불). nil 이면 들어온 화면으로 돌아간다.
  private let completionRoute: ReportRoute.Route?

  init(
    matchID: Int,
    scheduleID: Int,
    crewMatchUsecase: CrewMatchUsecasable,
    crewScheduleUsecase: CrewScheduleUsecasable,
    completionRoute: ReportRoute.Route?
  ) {
    self.modelData = CrewCancelJoinModelData(
      matchID: matchID,
      scheduleID: scheduleID,
      crewMatchUsecase: crewMatchUsecase,
      crewScheduleUsecase: crewScheduleUsecase
    )
    self.completionRoute = completionRoute
  }

  var body: some View {
    VStack(spacing: .zero) {
      MercuryNavigationBar(L10n.crewActionCancelJoin, titleFont: .bodyLargeBold) {
        Button {
          coordinator.pop()
        } label: {
          Asset.Images.arrowLeft.image
        }
      }

      if let preview = modelData.preview, preview.isCancellable {
        ScrollView(.vertical) {
          VStack(alignment: .leading, spacing: .zero) {
            refundSection(preview)
            CrewDetailDividerView()
            policySection(preview.policy)
            CrewDetailDividerView()
            CrewCancelReasonView(
              selected: modelData.reason,
              note: modelData.note,
              noteLimit: CrewCancelJoinModelData.noteLimit,
              onSelect: modelData.select,
              onNoteChange: modelData.updateNote,
              isNoteFocused: $isNoteFocused
            )
            .padding(.horizontal, 20)
            .padding(.vertical, 24)
          }
          // 빈 곳을 누르면 입력을 마친다.
          .contentShape(Rectangle())
          .onTapGesture {
            isNoteFocused = false
          }
        }
        .scrollDismissesKeyboard(.interactively)

        CrewBottomButtonBarView {
          CrewButtonView(title: L10n.crewActionCancelJoin, isEnabled: !modelData.isCancelling) {
            isNoteFocused = false
            confirmCancel(preview)
          }
        }
        .padding(.top, 12)
      } else {
        Spacer(minLength: 0)
      }
    }
    .background(Asset.Colors.neutralWhite.color)
    .navigationBarBackButtonHidden()
    .loading(modelData.isLoading || modelData.isCancelling)
    .alert(error: $modelData.error) {
      if modelData.preview == nil {
        coordinator.pop()
      }
    }
    .onChange(of: modelData.event) { _, event in
      guard let event else { return }
      modelData.event = nil
      handle(event)
    }
    .task {
      await modelData.onAppear()
    }
  }

  // MARK: - private method

  private func refundSection(_ preview: CrewRefundPreview) -> some View {
    VStack(spacing: 16) {
      VStack(spacing: .zero) {
        VStack(alignment: .trailing, spacing: 2) {
          HStack(alignment: .firstTextBaseline, spacing: 16) {
            Text(L10n.crewCancelRefundAmount)
              .fonts(.bodySmallRegular)
              .foregroundStyle(Asset.Colors.neutralSubtler.color)

            Spacer(minLength: 0)

            Text(CrewFormat.won(preview.refundAmount))
              .fonts(.titleMediumBold)
              .foregroundStyle(Asset.Colors.neutral.color)
          }

          refundRateText(preview)
            .fonts(.bodyMicroRegular)
        }
        .padding(16)

        VStack(spacing: 12) {
          if let schedule = modelData.schedule {
            row(label: L10n.crewJoinCrew, value: schedule.title)

            if let meetingStartAt = schedule.meetingStartAt {
              row(label: L10n.reportCrewListVisitDate, value: meetingText(meetingStartAt), isEmphasized: true)
            }
          }
          row(label: L10n.crewCancelPaid, value: paidText(preview))
          row(label: L10n.crewCancelFee, value: CrewFormat.won(preview.feeAmount))
          row(label: L10n.crewCancelReturnPoint, value: CrewFormat.point(preview.returnPoint))
        }
        .padding(16)
        .background(Asset.Colors.neutralLight.color)
      }
      .clipShape(RoundedRectangle(cornerRadius: 8))
      .overlay {
        RoundedRectangle(cornerRadius: 8)
          .stroke(Asset.Colors.neutralWeak.color, lineWidth: 1)
      }

      feeGuide()
    }
    .padding(.horizontal, 20)
    .padding(.top, 16)
    .padding(.bottom, 24)
  }

  /// 예) 참가비 30,000원의 50%, 비율만 primary
  private func refundRateText(_ preview: CrewRefundPreview) -> Text {
    let rate = "\(preview.refundRate)%"
    let text = L10n.crewCancelRefundRate(CrewFormat.won(modelData.fee), preview.refundRate)
    guard let range = text.range(of: rate, options: .backwards) else {
      return Text(text).foregroundStyle(Asset.Colors.neutralSubtler.color)
    }
    return Text(text[..<range.lowerBound]).foregroundStyle(Asset.Colors.neutralSubtler.color)
      + Text(text[range]).foregroundStyle(Asset.Colors.primary.color)
      + Text(text[range.upperBound...]).foregroundStyle(Asset.Colors.neutralSubtler.color)
  }

  /// 예) 2026.10.25(일) 10:00 (D-6)
  private func meetingText(_ date: Date) -> String {
    "\(CrewFormat.detailDateTime(date)) (\(CrewFormat.dDay(CrewFormat.daysUntil(date))))"
  }

  /// 예) 29,000원 + 1,000P. 한쪽만 냈으면 그것만
  private func paidText(_ preview: CrewRefundPreview) -> String {
    switch (preview.paidAmount > 0, preview.usedPoint > 0) {
    case (true, true): "\(CrewFormat.won(preview.paidAmount)) + \(CrewFormat.point(preview.usedPoint))"
    case (false, true): CrewFormat.point(preview.usedPoint)
    case (true, false), (false, false): CrewFormat.won(preview.paidAmount)
    }
  }

  private func feeGuide() -> some View {
    HStack(alignment: .top, spacing: 10) {
      Image(systemName: "p.circle")
        .font(.system(size: 12, weight: .regular))
        .foregroundStyle(Asset.Colors.neutralSubtler.color)
        .frame(width: 16, height: 18)

      // 쉼표가 든 문구는 시트에 쉼표를 넣을 수 없어 두 키를 잇는다.
      Text([L10n.crewCancelFeeGuideFirst, L10n.crewCancelFeeGuideSecond].joined(separator: ",\n"))
        .fonts(.bodyMiniRegular)
        .foregroundStyle(Asset.Colors.neutralSubtler.color)
        .fixedSize(horizontal: false, vertical: true)
    }
    .frame(maxWidth: .infinity, alignment: .leading)
    .padding(.horizontal, 16)
    .padding(.vertical, 12)
    .background(Asset.Colors.neutralLight.color)
    .clipShape(RoundedRectangle(cornerRadius: 8))
  }

  /// 환불 기준. 지금 해당하는 구간의 비율을 primary 로 강조한다.
  private func policySection(_ policy: [CrewRefundTier]) -> some View {
    VStack(alignment: .leading, spacing: 20) {
      Text(L10n.crewCancelPolicy)
        .fonts(.titleMediumBold)
        .foregroundStyle(Asset.Colors.neutral.color)

      VStack(spacing: 20) {
        ForEach(Array(policy.enumerated()), id: \.offset) { _, tier in
          HStack {
            Text(tier.label)
              .fonts(.bodyMediumRegular)
              .foregroundStyle(Asset.Colors.neutralSubtler.color)

            Spacer(minLength: 0)

            Text("\(tier.rate)%")
              .fonts(tier.isApplied ? .bodyMediumBold : .bodyMediumRegular)
              .foregroundStyle(tier.isApplied ? Asset.Colors.primary.color : Asset.Colors.neutral.color)
          }
        }
      }
    }
    .padding(.horizontal, 20)
    .padding(.vertical, 24)
  }

  private func row(label: String, value: String, isEmphasized: Bool = false) -> some View {
    HStack(alignment: .firstTextBaseline, spacing: 16) {
      Text(label)
        .fonts(.bodySmallRegular)
        .foregroundStyle(Asset.Colors.neutralSubtler.color)

      Spacer(minLength: 0)

      Text(value)
        .fonts(isEmphasized ? .bodySmallBold : .bodySmallRegular)
        .foregroundStyle(isEmphasized ? Asset.Colors.neutral.color : Asset.Colors.neutralSubtler.color)
        .lineLimit(1)
    }
  }

  /// C4-2 참가 취소 확인. 돌려받는 금액만 알리고 포인트 안내는 이 화면이 한다.
  private func confirmCancel(_ preview: CrewRefundPreview) {
    CrewAlert.choose(
      title: L10n.crewCancelConfirmTitle,
      description: CrewCancelConfirmText.description(preview),
      confirmTitle: L10n.crewActionCancelJoin
    ) {
      Task { await modelData.cancel() }
    }
  }

  private func handle(_ event: CrewCancelJoinEventType) {
    switch event {
    case .cancelled:
      MercuryToast.shared.present(title: L10n.crewCancelDoneToast, toastType: .common)
      NotificationCenter.default.post(name: .crewMatchDidCancel, object: nil)
      coordinator.pop()
      if let completionRoute {
        coordinator.push(.report(ReportRoute(route: completionRoute)))
      }
    case .notCancellable:
      CrewAlert.confirm(title: L10n.crewCancelUnableTitle, description: L10n.crewCancelUnableDesc) {
        coordinator.pop()
      }
    }
  }
}
