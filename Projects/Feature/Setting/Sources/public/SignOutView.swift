//
//  SignOutView.swift
//  MyPage
//
//  Created by 최수훈 on 11/8/25.
//

import SwiftUI

import AppFoundation
import UIComponent
import Domain
import Router

/// 탈퇴 (C11). 참여 중이거나 운영 중인 크루가 있으면 서버가 409 로 막고, 역할별 팝업으로 알린다.
public struct SignOutView: View {

  // MARK: - private property
  @EnvironmentObject private var coordinator: NavigationCoordinator<FeatureRoute>
  @Inject private var tokenInvalidator: AccessTokenInvalidatable
  @State private var modelData: SettingModelData
  @State private var isChecked: Bool = false
  @State private var isSigningOut: Bool = false
  @State private var error: Error?

  public init(settingUsecase: SettingUsecasable) {
    self.modelData = SettingModelData(
      settingUsecase: settingUsecase
    )
  }

  public var body: some View {
    VStack(spacing: .zero) {
      MercuryNavigationBar() {
        Button {
          coordinator.pop()
        } label: {
          Asset.Images.arrowLeft.image
        }
      }

      VStack(alignment: .leading, spacing: 8) {
        Text(L10n.crewSignoutTitle)
          .fonts(.headingSmallBold)
          .foregroundStyle(Asset.Colors.neutralContrast.color)
          .padding(.top, 24)
          .padding(.bottom, 16)

        SignOutNoticeRowView(text: L10n.crewSignoutPrivacy)

        SignOutNoticeRowView(
          text: L10n.crewSignoutInProgress,
          color: Asset.Colors.critical.color
        )
        .padding(.bottom, 24)
      }
      .padding(.horizontal, 20)
      .frame(maxWidth: .infinity, alignment: .leading)
      .background(.white)
      .padding(.bottom, 10)


      VStack(alignment: .leading) {
        Label {
          Text(L10n.crewSignoutCheck)
            .fonts(.bodyLargeRegular)
            .foregroundStyle(Asset.Colors.neutral.color)
        } icon: {
          ZStack {
            Asset.Images.sucessLine.image
              .opacity(isChecked ? 0 : 1) // 체크되면 투명해짐

            Asset.Images.successBlue.image
              .opacity(isChecked ? 1 : 0) // 체크되면 선명해짐
          }
        }
        .padding(.top, 21)
        .onTapGesture {

          withAnimation(.easeInOut(duration: 0.2)) {
            isChecked.toggle()
          }
        }

        Spacer()

        MercuryButton(L10n.settingSignout) {
          signOut()
        }
        .disabled(!isChecked || isSigningOut)
      }
      .padding(.horizontal, 20)
      .frame(maxWidth: .infinity, alignment: .leading)
      .background(.white)
    }
    .background(Asset.Colors.neutralWeak.color)
    .navigationBarBackButtonHidden()
    .alert(error: $error)
  }

  // MARK: - private method

  private func signOut() {
    guard isChecked, !isSigningOut else { return }
    // 오프라인이면 안내 시트만 띄우고 요청은 보내지 않는다.
    guard NetworkDisconnectPresenter.shared.ensureConnected() else { return }
    isSigningOut = true
    Task {
      defer { isSigningOut = false }
      do {
        try await modelData.signOut()
        // 토큰·유저정보·로컬 캐시를 모두 비우면 MainView 가 토큰 스트림을 받아
        // 루트를 SignInView 로 되돌린다.
        tokenInvalidator.invalidateAccessToken()
      } catch let error as CrewServerError where error.code == .crewInProgress {
        presentInProgressAlert(error.inProgress)
      } catch {
        Log.debug("탈퇴 실패: \(error)")
        // 요청 도중 끊긴 경우에는 같은 안내 시트로, 그 밖에는 오류 팝업으로 알린다.
        guard NetworkDisconnectPresenter.shared.ensureConnected() else { return }
        self.error = error.toMercuryError() ?? MercuryError(.unknown)
      }
    }
  }

  /// 409 CREW_IN_PROGRESS: 크루원은 내 크루로, 크루장은 크루장 센터로 안내한다. 둘 다면 서버가 크루장으로 준다.
  private func presentInProgressAlert(_ detail: CrewInProgressDetail?) {
    guard let detail else {
      MercuryAlert.shared.present(
        type: .confirmable(
          information: AlertConfirmInformation(
            title: L10n.crewSignoutMemberTitle,
            description: L10n.crewSignoutInProgress,
            confirmButtonTitle: L10n.commonClose,
            onConfirm: { }
          )
        )
      )
      return
    }
    let count = "\(detail.count)"
    switch detail.role {
    case .member:
      MercuryAlert.shared.present(
        type: .cancallable(
          information: AlertCancellableInformation(
            title: L10n.crewSignoutMemberTitle,
            description: L10n.crewSignoutMemberMessage(count),
            confirmButtonTitle: L10n.crewSignoutMemberAction,
            cancelButtonTitle: L10n.commonClose,
            onConfirm: { coordinator.push(.report(ReportRoute(route: .myCrew))) },
            onCancel: { }
          )
        )
      )
    case .leader:
      MercuryAlert.shared.present(
        type: .cancallable(
          information: AlertCancellableInformation(
            title: L10n.crewSignoutLeaderTitle,
            description: L10n.crewSignoutLeaderMessage(count),
            confirmButtonTitle: L10n.settingCrewLeaderCenter,
            cancelButtonTitle: L10n.commonClose,
            onConfirm: { coordinator.push(.report(ReportRoute(route: .crewLeaderCenter))) },
            onCancel: { }
          )
        )
      )
    }
  }
}
