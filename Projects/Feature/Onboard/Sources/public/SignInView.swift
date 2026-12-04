//
//  AppleSignInButton.swift
//  Onboarding
//
//  Created by 송하민 on 9/16/24.
//

import Foundation
import SwiftUI
import Combine

import UIComponent
import AppFoundation
import Domain
import Router

public struct SignInView: View {
  @State private var modelData: OnboardingModelData
  @State private var error: Error?
  /// 정지 계정 안내. 로그아웃을 고를 때까지 팝업이 닫히면 다시 띄운다 (1:1 문의에서 돌아와도 다시 팝업).
  @State private var suspension: UserSuspension?

  private var onComplete: (() -> Void)?
  /// 정지 팝업의 1:1 문의. 없으면 메일을 열지 않는다.
  private let mailManager: MailManagerable?

  public init(
    onComplete: (() -> Void)? = nil,
    serviceSignInUsecasable: ServiceSignInUsecasable,
    locationUsecasable: LocationUsecasable,
    mailManager: MailManagerable? = nil
  ) {
    self.onComplete = onComplete
    self.mailManager = mailManager
    self.modelData = OnboardingModelData(
      serviceSignInUsecasable: serviceSignInUsecasable,
      locationUsecasable: locationUsecasable
    )
  }

  public var body: some View {
    ZStack {
      VStack(spacing: .zero) {
        Spacer()
        Asset.Images.slugWithTitle.image
        Spacer()

        VStack(spacing: 8) {
          ForEach(OauthProvider.allCases) { type in
            SignInButtonView(type: type) {
              await handleSignIn(with: type)
            }
            .padding(.horizontal, 20)
          }
        }
        .padding(.bottom, 50)
      }
    }
    .alert(error: $error)
    .loading(modelData.isLoading)
    .onChange(of: MercuryAlert.shared.type == nil) { _, isAlertClosed in
      // 정지 팝업은 로그아웃 말고는 닫히지 않는다. 1:1 문의로 메일을 열고 돌아오면 다시 보인다.
      guard isAlertClosed, suspension != nil else { return }
      presentSuspendedAlert()
    }
  }

  @MainActor
  private func handleSignIn(with provider: OauthProvider) async {
    // 오프라인 안내는 앱 전역에서 쓰는 네트워크 끊김 바텀시트로 통일한다.
    guard NetworkDisconnectPresenter.shared.ensureConnected() else { return }

    do {
      try await modelData.oauthSignIn(provider)
      onComplete?()
    } catch let error as CrewServerError where error.code == .userDormant {
      presentDormantAlert()
    } catch let error as UserSuspendedError {
      suspension = error.suspension
      presentSuspendedAlert()
    } catch let error as CrewServerError where error.code == .userSuspended {
      // 서버가 정지 계정 로그인을 403 으로 막은 경우. 건수를 모르니 사유 기본 문구만 보인다.
      suspension = UserSuspension(reason: nil, suspendedAt: nil, cancelledScheduleCount: 0, cancelledMatchCount: 0)
      presentSuspendedAlert()
    } catch let error as MercuryError {
      self.error = error
    } catch {
      self.error = MercuryError(.unknown)
    }
  }

  // MARK: - 휴면, 정지 (C12)

  @MainActor
  private func presentDormantAlert() {
    AccountStatusAlert.presentDormant(
      onRelease: {
        Task { await reactivate() }
      },
      onCancel: {
        modelData.cancelReactivation()
      }
    )
  }

  @MainActor
  private func reactivate() async {
    do {
      try await modelData.reactivate()
      onComplete?()
    } catch let error as UserSuspendedError {
      suspension = error.suspension
      presentSuspendedAlert()
    } catch {
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
    }
  }

  @MainActor
  private func presentSuspendedAlert() {
    guard let suspension else { return }
    AccountStatusAlert.presentSuspended(
      suspension,
      onInquiry: {
        mailManager?.openMail(
          recipient: L10n.mypageSlugEmailAddress,
          title: L10n.mypageChatTitle,
          body: L10n.mypageChatBody
        )
      },
      onLogout: {
        // 정지 계정은 토큰을 저장하지 않았으니 안내를 닫으면 로그인 전 화면 그대로다.
        self.suspension = nil
      }
    )
  }
}
