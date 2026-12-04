import SwiftUI

import Domain
import MyPage
import Router
import UIComponent

/// 로그인, 서버 없이 설정 탭(D0)과 닉네임 변경(D0-1)을 확인하는 샘플 앱.
/// 실행 인자 `-catalog <id>` 를 주면 그 화면으로 바로 연다.
@main
struct MyPageSampleApp: App {
  @StateObject private var coordinator = NavigationCoordinator<FeatureRoute>()
  @State private var scenario: MyPageSampleScenarioType?

  var body: some Scene {
    WindowGroup {
      // 앱과 같이 알림창, 토스트가 화면 위에 뜨게 한다.
      OverlayWindowView {
        NavigationStack(path: $coordinator.rootStack) {
          rootView()
            .navigationDestination(for: FeatureRoute.self) { route in
              if case .myPage(let myPageRoute) = route {
                MyPageViewFactory(mypageUsecase: SampleMyPageUsecase.shared)
                  .makeView(myPageRoute)
              } else {
                // 다른 모듈의 화면(임장크루, 설정 등)은 샘플앱에 없어 어디로 가는지만 보여준다.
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
              let entry = MyPageSampleScenarioType(rawValue: id) else { return }
        open(entry)
      }
    }
  }

  @ViewBuilder
  private func rootView() -> some View {
    if let scenario {
      MyPageView(
        userProfileUsecase: SampleMyPageUsecase.shared,
        crewMatchUsecase: SampleCrewMatchUsecase(failsSummary: scenario.failsCounts),
        crewOperationUsecase: SampleCrewOperationUsecase(),
        crewPointUsecase: SampleCrewPointUsecase(failsBalance: scenario.failsCounts),
        crewLeaderUsecase: SampleCrewLeaderUsecase(status: scenario.crewLeaderStatus)
      )
      // 시나리오가 바뀌면 화면 상태를 새로 만든다.
      .id(scenario)
    } else {
      List(MyPageSampleScenarioType.allCases) { entry in
        Button(entry.title) { open(entry) }
      }
      .navigationTitle("MyPage 샘플")
    }
  }

  private func open(_ entry: MyPageSampleScenarioType) {
    scenario = entry
    if entry == .nicknameEdit {
      coordinator.push(.myPage(MyPageRoute(route: .nicknameEdit(nickname: "해리"))))
    }
  }
}
