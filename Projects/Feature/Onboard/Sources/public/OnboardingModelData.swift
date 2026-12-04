//
//  SignInStore.swift
//  SignIn
//
//  Created by 송하민 on 10/4/24.
//

import Foundation
import SwiftUI
import Combine
import CoreLocation

import AppFoundation
import Domain

@Observable
public final class OnboardingModelData {
  var isLoading: Bool = false
  
  private let serviceSignInUsecasable: ServiceSignInUsecasable
  private let locationUsecasable: LocationUsecasable
  private let oauthSignInProviderFactory: SignInProviderFactory
  /// 휴면 계정 로그인에서 받은 provider 와 id_token (휴면 해제에 다시 쓴다)
  @ObservationIgnored private var pendingReactivation: (provider: OauthProvider, token: OauthSignInToken)?
  
  public init(
    serviceSignInUsecasable: ServiceSignInUsecasable,
    locationUsecasable: LocationUsecasable,
    oauthSignInProviderFactory: SignInProviderFactory = SignInProviderFactory()
  ) {
    self.serviceSignInUsecasable = serviceSignInUsecasable
    self.locationUsecasable = locationUsecasable
    self.oauthSignInProviderFactory = oauthSignInProviderFactory
  }
  
  @MainActor
  private func setLoading(_ value: Bool) {
    self.isLoading = value
  }
  
  private func serviceSignIn(provider: OauthProvider, oauthSignInToken: OauthSignInToken) async throws {
    await setLoading(true)
    do {
      try await serviceSignInUsecasable.serviceSignIn(
        oauthProvider: provider,
        oauthSignInToken: oauthSignInToken
      )
    } catch {
      await setLoading(false)
      throw error
    }
    await setLoading(false)
  }
  
  func oauthSignIn(_ oauthProvider: OauthProvider) async throws {
    let oauthSignInProvider = oauthSignInProviderFactory.createProvider(provider: oauthProvider)
    let oauthSignInToken = try await oauthSignInProvider.signIn()
    do {
      try await serviceSignIn(provider: oauthProvider, oauthSignInToken: oauthSignInToken)
    } catch let error as CrewServerError where error.code == .userDormant {
      // 휴면 해제는 로그인 때와 같은 id_token 으로 하므로 팝업에서 고를 때까지 들고 있는다.
      pendingReactivation = (oauthProvider, oauthSignInToken)
      throw error
    }
  }

  /// 휴면 해제 후 로그인 (C12 '휴면 해제')
  func reactivate() async throws {
    guard let pending = pendingReactivation else { return }
    pendingReactivation = nil
    await setLoading(true)
    do {
      try await serviceSignInUsecasable.reactivate(
        oauthProvider: pending.provider,
        oauthSignInToken: pending.token
      )
    } catch {
      await setLoading(false)
      throw error
    }
    await setLoading(false)
  }

  /// 휴면 팝업에서 취소하면 받아 둔 id_token 을 버린다.
  func cancelReactivation() {
    pendingReactivation = nil
  }
  
  func requestUserPermission() {
    UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .badge, .sound]) { granted, _ in
      if granted {
        Log.debug("알림 등록이 완료되었습니다.") // TODO: Analytics send
      }
    }
    Task {
      _ = await locationUsecasable.requestUserAuthorization()
    }
  }
}
