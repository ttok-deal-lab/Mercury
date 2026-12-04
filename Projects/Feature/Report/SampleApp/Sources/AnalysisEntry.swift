import SwiftUI

import Domain
import Router
import Report
import UIComponent

/// 로그인, 서버 없이 임장크루 화면과 상태를 확인하는 샘플 앱.
/// 실행 인자 `-catalog <id>` 를 주면 그 화면으로 바로 연다.
@main
struct ReportSampleApp: App {
  @StateObject private var coordinator = NavigationCoordinator<FeatureRoute>()
  @State private var rootScreen: SampleRootScreenType = .catalog
  /// 실행 인자로 화면을 바로 연 경우(스크린샷 자동화)에는 화면을 가리는 카탈로그 버튼을 숨긴다.
  @State private var isOpenedByLaunchArgument = false
  
  var body: some Scene {
    WindowGroup {
      // 앱과 같이 알림창, 토스트, 로딩이 화면 위에 뜨게 한다.
      OverlayWindowView {
        NavigationStack(path: $coordinator.rootStack) {
          rootView()
            .navigationDestination(for: FeatureRoute.self) { route in
              if case .report(let reportRoute) = route {
                ReportViewFactory<SampleLocationPickerView>(
                  auctionSearchFilterUsecase: SampleAuctionSearchFilterUsecase(),
                  addressSearchUsecase: SampleAddressSearchUsecase(),
                  crewLeaderUsecase: SampleCrewLeaderUsecase(),
                  crewScheduleUsecase: SampleCrewScheduleUsecase.shared,
                  localStorageUsecase: SampleLocalStorageUsecase.shared,
                  crewUsecases: ReportCrewUsecases(
                    match: SampleCrewMatchUsecase.shared,
                    order: SampleCrewOrderUsecase.shared,
                    point: SampleCrewPointUsecase.shared,
                    notice: SampleCrewNoticeUsecase.shared,
                    comment: SampleCrewCommentUsecase.shared,
                    community: SampleCrewCommunityUsecase.shared,
                    review: SampleCrewReviewUsecase.shared,
                    report: SampleCrewReportUsecase.shared,
                    introTemplate: SampleCrewIntroTemplateUsecase.shared,
                    settlement: SampleCrewSettlementUsecase.shared,
                    operation: SampleCrewOperationUsecase.shared,
                    notification: SampleUserNotificationUsecase.shared
                  )
                )
                .makeView(reportRoute)
              } else {
                // 다른 모듈의 화면(매물 상세 등)은 샘플앱에 없어 어디로 가는지만 보여준다.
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
              let entry = SampleCatalogEntry.entry(id: id) else { return }
        isOpenedByLaunchArgument = true
        open(entry)
      }
    }
  }
  
  @ViewBuilder
  private func rootView() -> some View {
    switch rootScreen {
    case .catalog:
      SampleCatalogView(onSelect: open)
    case .reportTab:
      ReportView(
        crewLeaderUsecase: SampleCrewLeaderUsecase(),
        crewScheduleUsecase: SampleCrewScheduleUsecase.shared,
        auctionSearchFilterUsecase: SampleAuctionSearchFilterUsecase(),
        notificationUsecase: SampleUserNotificationUsecase.shared
      )
      .overlay(alignment: .bottomLeading) { catalogButton() }
    case .gallery(let page):
      ReportDebugGalleryView(page: page)
        .overlay(alignment: .bottomLeading) { catalogButton() }
    case .propertyDetail(let salesID):
      SamplePropertyDetailView(salesID: salesID)
        .overlay(alignment: .bottomLeading) { catalogButton() }
    }
  }
  
  private func open(_ entry: SampleCatalogEntry) {
    switch entry.destination {
    case .root(let screen):
      rootScreen = screen
    case .route(let route):
      coordinator.push(route)
    }
  }
  
  @ViewBuilder
  private func catalogButton() -> some View {
    if !isOpenedByLaunchArgument {
      Button("카탈로그") {
        coordinator.popToRoot()
        rootScreen = .catalog
      }
      .font(.caption)
      .buttonStyle(.bordered)
      .padding(12)
    }
  }
}
