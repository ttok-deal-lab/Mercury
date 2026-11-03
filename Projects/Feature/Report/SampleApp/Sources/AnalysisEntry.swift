import SwiftUI

import Domain
import Router
import Report

/// 로그인·서버 없이 임장크루 화면 흐름(목록 → 크루장 신청 → 프로필 작성 → 완료) 을 확인하는 샘플 앱.
@main
struct ReportSampleApp: App {
  @StateObject private var coordinator = NavigationCoordinator<FeatureRoute>()
  
  var body: some Scene {
    WindowGroup {
      NavigationStack(path: $coordinator.rootStack) {
        ReportView(
          crewLeaderUsecase: SampleCrewLeaderUsecase(),
          crewScheduleUsecase: SampleCrewScheduleUsecase.shared,
          auctionSearchFilterUsecase: SampleAuctionSearchFilterUsecase()
        )
          // 앱에서는 설정 탭 '크루장 센터' 로 들어간다. 샘플 앱에는 설정 탭이 없어 바로 가는 버튼을 둔다.
          .overlay(alignment: .bottomTrailing) {
            Button("크루장 센터") {
              coordinator.push(.report(ReportRoute(route: .crewLeaderCenter)))
            }
            .buttonStyle(.borderedProminent)
            .padding(20)
          }
          .navigationDestination(for: FeatureRoute.self) { route in
            if case .report(let reportRoute) = route {
              ReportViewFactory<SampleLocationPickerView>(
                auctionSearchFilterUsecase: SampleAuctionSearchFilterUsecase(),
                addressSearchUsecase: SampleAddressSearchUsecase(),
                crewLeaderUsecase: SampleCrewLeaderUsecase(),
                crewScheduleUsecase: SampleCrewScheduleUsecase.shared
              )
              .makeView(reportRoute)
            } else {
              EmptyView()
            }
          }
      }
      .environmentObject(coordinator)
    }
  }
}
