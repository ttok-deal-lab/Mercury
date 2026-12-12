import SwiftUI

import AppFoundation
import Domain
import Router
import Setting
import UIComponent

/// 로그인, 서버 없이 설정(B1-6), 차단한 사용자(B1-7), 탈퇴 팝업(C11)을 확인하는 샘플 앱.
/// 실행 인자 `-catalog <id>` 를 주면 그 화면으로 바로 연다.
@main
struct SettingEntry: App {
  @StateObject private var coordinator = NavigationCoordinator<FeatureRoute>()
  @State private var showsSettings = false

  init() {
    // 설정 화면들이 @Inject 로 꺼내는 의존성
    let tokenManager = SampleAccessTokenManager()
    MercuryContainer.shared.register(AccessTokenManagable.self, instance: tokenManager)
    MercuryContainer.shared.register(AccessTokenInvalidatable.self, instance: tokenManager)
    MercuryContainer.shared.register(AppConfigService.self, instance: SampleAppConfigService())
  }

  var body: some Scene {
    WindowGroup {
      // 앱과 같이 알림창, 토스트가 화면 위에 뜨게 한다.
      OverlayWindowView {
        NavigationStack(path: $coordinator.rootStack) {
          rootView()
            .navigationDestination(for: FeatureRoute.self) { route in
              if case .setting(let settingRoute) = route {
                SettingViewFactory(
                  settingUsecase: SampleSettingUsecase.shared,
                  crewCommunityUsecase: SampleCrewCommunityUsecase.shared
                )
                .makeView(settingRoute)
              } else {
                // 다른 모듈의 화면(약관, 임장크루 등)은 샘플앱에 없어 어디로 가는지만 보여준다.
                Text("다른 모듈 화면: \(String(describing: route))")
                  .font(.footnote)
                  .padding()
              }
            }
        }
        .environmentObject(coordinator)
      }
      .task {
        guard let id = UserDefaults.standard.string(forKey: "catalog"),
              let screen = SettingSampleScreenType(rawValue: id) else { return }
        open(screen)
      }
    }
  }

  @ViewBuilder
  private func rootView() -> some View {
    if showsSettings {
      SettingView(settingUsecase: SampleSettingUsecase.shared)
    } else {
      List(SettingSampleScreenType.allCases) { screen in
        Button(screen.title) { open(screen) }
      }
      .navigationTitle("Setting 샘플")
    }
  }

  /// 앱과 같은 순서(설정 → 하위 화면)로 쌓는다.
  private func open(_ screen: SettingSampleScreenType) {
    showsSettings = true
    if let route = screen.route {
      coordinator.push(.setting(SettingRoute(route: route)))
    }
  }
}
