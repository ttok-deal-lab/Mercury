//
//  CrewPaymentView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import AppFoundation
import Domain
import Router
import UIComponent

/// 결제 (B4, 포인트로 전액 B4-1). 결제 남은 시간, 포인트 사용, 금액 요약, 필수 동의, 결제하기.
/// 결제 대상(참가비, 보고서 구매)과 결제 뒤 갈 화면은 만드는 쪽이 정한다.
struct CrewPaymentView: View {
  @EnvironmentObject private var coordinator: NavigationCoordinator<FeatureRoute>
  @Environment(\.openURL) private var openURL
  @State private var modelData: CrewPaymentModelData
  @FocusState private var isPointFocused: Bool

  /// 결제를 마치면 갈 화면. 주문 ID 를 받는다 (무료이거나 모르면 nil).
  /// nil 을 돌려주면 결제 화면만 닫는다 (보고서 구매: 아래 크루장 보고서 화면이 다시 받아 구매 후 모습이 된다).
  private let completionRoute: (Int?) -> ReportRoute.Route?

  /// 참가비, 보고서 구매에 따라 금액 줄과 포인트 전액 문구가 다르다.
  private var productType: CrewPaymentProductType {
    modelData.summary?.productType ?? .join
  }

  init(
    target: CrewPaymentTarget,
    crewPointUsecase: CrewPointUsecasable,
    completionRoute: @escaping (Int?) -> ReportRoute.Route?
  ) {
    self.modelData = CrewPaymentModelData(target: target, crewPointUsecase: crewPointUsecase)
    self.completionRoute = completionRoute
  }

  var body: some View {
    VStack(spacing: .zero) {
      MercuryNavigationBar(leftButtons: {
        Button {
          coordinator.pop()
        } label: {
          Asset.Images.arrowLeft.image
        }
      })

      if let summary = modelData.summary {
        ScrollView(.vertical) {
          VStack(alignment: .leading, spacing: .zero) {
            header(summary)
            CrewDetailDividerView()
            pointSection()
            CrewDetailDividerView()
            agreementSection()
          }
          // 숫자 키패드에는 닫기 키가 없어 빈 곳을 누르면 입력을 마친다.
          .contentShape(Rectangle())
          .onTapGesture {
            isPointFocused = false
          }
        }
        .scrollDismissesKeyboard(.interactively)

        CrewBottomButtonBarView {
          CrewButtonView(
            title: modelData.isAllPoint ? productType.allPointButtonTitle : L10n.crewActionPay,
            isEnabled: modelData.canPay
          ) {
            isPointFocused = false
            Task { await modelData.pay() }
          }
        }
        .padding(.top, 12)
      } else {
        Spacer(minLength: 0)
      }
    }
    .background(Asset.Colors.neutralWhite.color)
    .navigationBarBackButtonHidden()
    .loading(modelData.isLoading || modelData.isPaying)
    .alert(error: $modelData.error) {
      if modelData.closesOnError {
        coordinator.pop()
      }
    }
    .onChange(of: modelData.event) { _, event in
      guard let event else { return }
      modelData.event = nil
      handle(event)
    }
    .onChange(of: isPointFocused) { _, isFocused in
      if !isFocused {
        modelData.finishPointEditing()
      }
    }
    .task {
      await modelData.onAppear()
    }
    .task {
      // 결제 남은 시간이 0 이 되는 순간을 놓치지 않게 1초마다 확인한다.
      while !Task.isCancelled {
        try? await Task.sleep(for: .seconds(1))
        modelData.checkExpiry()
      }
    }
  }

  // MARK: - private method

  /// 예) 29:41 남음 ↵ 29,000원을 결제할게요 ↵ 크루 제목 ↵ 임장일 2026.10.25(일) 10:00
  private func header(_ summary: CrewPaymentSummary) -> some View {
    VStack(alignment: .leading, spacing: .zero) {
      if let expiresAt = summary.expiresAt {
        CrewCountdownLabelView(countdown: .payment(dueAt: expiresAt), size: .large)
          .padding(.bottom, 14)
      }

      Text(modelData.isAllPoint ? L10n.crewPayTitlePoint(CrewFormat.point(modelData.usePoint)) : L10n.crewPayTitleWon(CrewFormat.won(modelData.cashAmount)))
        .fonts(.headingSmallBold)
        .foregroundStyle(Asset.Colors.neutralContrast.color)
        .padding(.bottom, 20)

      Text(summary.title)
        .fonts(.bodyMediumBold)
        .foregroundStyle(Asset.Colors.neutral.color)
        .lineLimit(1)

      if let subtitle = summary.subtitle {
        Text(subtitle)
          .fonts(.bodyMiniRegular)
          .foregroundStyle(Asset.Colors.neutralSubtler.color)
          .padding(.top, 4)
      }
    }
    .frame(maxWidth: .infinity, alignment: .leading)
    .padding(.horizontal, 20)
    .padding(.top, 24)
    .padding(.bottom, 24)
  }

  private func pointSection() -> some View {
    VStack(alignment: .leading, spacing: .zero) {
      HStack(alignment: .firstTextBaseline) {
        Text(L10n.crewPayPoint)
          .fonts(.bodyMiniBold)
          .foregroundStyle(Asset.Colors.neutral.color)

        Spacer(minLength: 0)

        Text(L10n.crewPayPointBalance(CrewFormat.point(modelData.balance)))
          .fonts(.bodyMiniRegular)
          .foregroundStyle(Asset.Colors.neutralSubtler.color)
      }
      .padding(.bottom, 12)

      HStack(spacing: 8) {
        pointField()

        Button {
          isPointFocused = false
          modelData.useAllPoint()
        } label: {
          Text(L10n.crewPayPointUseAll)
            .fonts(.bodySmallRegular)
            .foregroundStyle(Asset.Colors.neutral.color)
            .padding(.horizontal, 12)
            .frame(height: 44)
            .background(Asset.Colors.neutralWeak.color)
            .clipShape(RoundedRectangle(cornerRadius: 8))
        }
      }

      // 쉼표가 든 문구는 시트에 쉼표를 넣을 수 없어 두 키를 잇는다.
      Text([L10n.crewPayPointGuideRate, L10n.crewPayPointGuideUnit].joined(separator: ", "))
        .fonts(.bodyMicroRegular)
        .foregroundStyle(Asset.Colors.neutralSubtler.color)
        .padding(.top, 10)

      amountSummary()
        .padding(.top, 24)

      guide()
        .padding(.top, 16)
    }
    .padding(.horizontal, 20)
    .padding(.vertical, 24)
  }

  private func pointField() -> some View {
    HStack(spacing: 8) {
      TextField(
        "0",
        text: Binding(
          get: { modelData.pointText },
          set: { modelData.updatePointText($0) }
        )
      )
      .keyboardType(.numberPad)
      .focused($isPointFocused)
      .toolbar {
        ToolbarItemGroup(placement: .keyboard) {
          Spacer()
          Button {
            isPointFocused = false
          } label: {
            Image(systemName: "keyboard.chevron.compact.down")
          }
        }
      }
      .fonts(.bodyMediumRegular)
      .foregroundStyle(Asset.Colors.neutral.color)

      // 단위 글자는 포인트 표기 형식(%@P)에서 숫자 자리를 비워 얻는다.
      Text(L10n.crewFormatPoint(""))
        .fonts(.bodyMediumRegular)
        .foregroundStyle(Asset.Colors.neutralSubtler.color)
    }
    .padding(.horizontal, 16)
    .frame(height: 46)
    .background(Asset.Colors.neutralLight.color)
    .clipShape(RoundedRectangle(cornerRadius: 8))
    .overlay {
      if isPointFocused {
        RoundedRectangle(cornerRadius: 8)
          .stroke(Asset.Colors.primary.color, lineWidth: 1)
      }
    }
  }

  /// 결제 금액 = 참가비 − 포인트 사용
  private func amountSummary() -> some View {
    VStack(spacing: .zero) {
      HStack(alignment: .firstTextBaseline) {
        Text(L10n.crewPayAmount)
          .fonts(.bodySmallRegular)
          .foregroundStyle(Asset.Colors.neutralSubtler.color)

        Spacer(minLength: 0)

        Text(CrewFormat.won(modelData.cashAmount))
          .fonts(.titleMediumBold)
          .foregroundStyle(Asset.Colors.neutral.color)
      }
      .padding(16)

      VStack(spacing: 12) {
        summaryRow(label: productType.amountLabel, value: CrewFormat.won(modelData.summary?.amount ?? 0))
        // 쓴 포인트가 없으면 부호 없이 0P 로 둔다.
        summaryRow(
          label: L10n.crewPayPointUsed,
          value: modelData.usePoint > 0 ? CrewFormat.signedPoint(-modelData.usePoint) : CrewFormat.point(0)
        )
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

  private func summaryRow(label: String, value: String) -> some View {
    HStack {
      Text(label)
        .fonts(.bodySmallRegular)
        .foregroundStyle(Asset.Colors.neutralSubtler.color)

      Spacer(minLength: 0)

      Text(value)
        .fonts(.bodySmallRegular)
        .foregroundStyle(Asset.Colors.neutralSubtler.color)
    }
  }

  /// 결제창 안내. 포인트로 전액이면 결제창 없이 확정된다고 알린다 (B4-1).
  private func guide() -> some View {
    HStack(alignment: .top, spacing: 10) {
      Image(systemName: modelData.isAllPoint ? "checkmark" : "creditcard")
        .font(.system(size: 12, weight: .regular))
        .foregroundStyle(Asset.Colors.neutralSubtler.color)
        .frame(width: 16, height: 18)

      Text(modelData.isAllPoint ? productType.allPointGuide : L10n.crewPayMethodGuide)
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

  private func agreementSection() -> some View {
    VStack(alignment: .leading, spacing: 16) {
      Button {
        isPointFocused = false
        modelData.toggleAllAgreements()
      } label: {
        HStack(spacing: 12) {
          checkIcon(isOn: modelData.isAllAgreed, size: 24)

          Text(L10n.crewPayAgreeAll)
            .fonts(.bodyLargeBold)
            .foregroundStyle(Asset.Colors.neutral.color)
        }
      }
      .buttonStyle(.plain)

      ForEach(CrewPaymentAgreementType.allCases, id: \.self) { agreement in
        agreementRow(agreement)
      }
    }
    .padding(.horizontal, 20)
    .padding(.vertical, 24)
  }

  private func agreementRow(_ agreement: CrewPaymentAgreementType) -> some View {
    HStack(spacing: 10) {
      Button {
        isPointFocused = false
        modelData.toggle(agreement)
      } label: {
        HStack(spacing: .zero) {
          checkIcon(isOn: modelData.agreements.contains(agreement), size: 20)
            .padding(.trailing, 12)

          Text(L10n.crewPayAgreeRequired)
            .fonts(.bodySmallRegular)
            .foregroundStyle(Asset.Colors.neutral.color)
            .padding(.trailing, 6)

          Text(agreement.title)
            .fonts(.bodySmallRegular)
            .foregroundStyle(Asset.Colors.neutralSubtler.color)
            .lineLimit(1)

          Spacer(minLength: 0)
        }
        .contentShape(Rectangle())
      }
      .buttonStyle(.plain)

      if let url = agreement.documentURL {
        Button {
          openURL(url)
        } label: {
          Asset.Images.arrowRightNoShaftGray.image
            .resizable()
            .frame(width: 16, height: 16)
        }
      }
    }
  }

  private func checkIcon(isOn: Bool, size: CGFloat) -> some View {
    (isOn ? Asset.Images.roundCheck.image : Asset.Images.roundUncheck.image)
      .resizable()
      .frame(width: size, height: size)
  }

  private func handle(_ event: CrewPaymentEventType) {
    switch event {
    case .completed(let orderID):
      // 결제 화면은 다시 돌아올 일이 없어 닫고, 갈 화면(참가 확정)이 있으면 그 화면으로 바꿔 끼운다.
      coordinator.pop()
      if let route = completionRoute(orderID) {
        coordinator.push(.report(ReportRoute(route: route)))
      }
    case .expired:
      CrewAlert.confirm(title: L10n.crewPayFailExpiredTitle, description: L10n.crewCancelReasonExpired) {
        coordinator.pop()
      }
    case .crewCancelled:
      CrewAlert.confirm(title: L10n.crewPayFailCancelledTitle, description: L10n.crewPayFailCancelledDesc) {
        coordinator.pop()
      }
    case .paymentFailed:
      // 남은 시간은 그대로이고, 다시 결제는 결제 준비부터 새로 한다.
      CrewAlert.choose(title: L10n.crewPayFailTitle, description: L10n.crewPayFailDesc, confirmTitle: L10n.crewPayRetry) {
        Task { await modelData.pay() }
      }
    case .pointInvalid:
      CrewAlert.confirm(title: L10n.crewPayFailPointTitle, description: L10n.crewPayFailPointDesc) {
        Task { await modelData.reloadBalance() }
      }
    case .unsupported:
      CrewAlert.confirm(title: L10n.crewPayUnsupportedTitle, description: L10n.crewPayUnsupportedDesc)
    }
  }
}
