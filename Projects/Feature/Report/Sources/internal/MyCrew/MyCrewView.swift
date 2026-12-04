//
//  MyCrewView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import AppFoundation
import Domain
import Router
import UIComponent

/// 내 크루 (C2-1 진행 중, C2-2 완료된 임장, C2-3 취소/환불, C2-5 올린 보고서, C2-6 크루장 보고서).
/// 위에 타일 3개(누르면 그 탭), 아래 탭 3개, 참여한 크루 탭에는 칩 3개와 카드 목록.
struct MyCrewView: View {
  @EnvironmentObject private var coordinator: NavigationCoordinator<FeatureRoute>
  @State private var modelData: MyCrewModelData
  @State private var reportsModelData: MyCrewReportsModelData

  init(initialChip: MyCrewChipType, crewMatchUsecase: CrewMatchUsecasable, crewReportUsecase: CrewReportUsecasable) {
    self.modelData = MyCrewModelData(initialChip: initialChip, crewMatchUsecase: crewMatchUsecase)
    self.reportsModelData = MyCrewReportsModelData(crewReportUsecase: crewReportUsecase)
  }

  var body: some View {
    VStack(spacing: .zero) {
      MercuryNavigationBar(L10n.crewMycrewTitle, titleFont: .bodyLargeBold) {
        Button {
          coordinator.pop()
        } label: {
          Asset.Images.arrowLeft.image
        }
      }

      ScrollView(.vertical) {
        LazyVStack(spacing: .zero, pinnedViews: [.sectionHeaders]) {
          tiles()

          CrewDetailDividerView()

          Section {
            content()
          } header: {
            sectionHeader()
          }
        }
      }
      .refreshable {
        let tab = modelData.selectedTab
        async let matches: Void = modelData.refresh()
        async let reports: Void = reportsModelData.load(tab)
        _ = await (matches, reports)
      }
    }
    .background(Asset.Colors.neutralWhite.color)
    .navigationBarBackButtonHidden()
    .loading(modelData.isLoading)
    .alert(error: $modelData.error)
    .alert(error: $reportsModelData.error)
    .onReceive(NotificationCenter.default.publisher(for: .crewMatchDidCancel)) { _ in
      Task { await modelData.showCancelRecords() }
    }
    .onReceive(NotificationCenter.default.publisher(for: .crewReportDidPurchase)) { _ in
      Task { await reportsModelData.load(.leaderReport) }
    }
    .task {
      await modelData.onAppear()
    }
    // 탭을 고를 때와 화면에 돌아올 때 다시 받아 산 보고서가 '구매 완료'로 바뀐다.
    .task(id: modelData.selectedTab) {
      await reportsModelData.load(modelData.selectedTab)
    }
  }

  // MARK: - private method

  private func tiles() -> some View {
    HStack(spacing: 8) {
      MyCrewTileView(title: L10n.crewMycrewCompleted, count: modelData.summary?.completedCount ?? 0) {
        Task { await modelData.openCompleted() }
      }
      MyCrewTileView(title: L10n.crewMycrewMyReport, count: modelData.summary?.myReportCount ?? 0) {
        modelData.select(.myReport)
      }
      MyCrewTileView(title: L10n.crewMycrewLeaderReport, count: modelData.summary?.leaderReportCount ?? 0) {
        modelData.select(.leaderReport)
      }
    }
    .padding(.horizontal, 20)
    .padding(.top, 16)
    .padding(.bottom, 20)
  }

  private func sectionHeader() -> some View {
    VStack(alignment: .leading, spacing: .zero) {
      UnderlineTabBar(
        tabs: MyCrewTabType.allCases,
        selected: Binding(
          get: { modelData.selectedTab },
          set: { modelData.select($0) }
        ),
        title: { $0.title }
      )

      if modelData.selectedTab == .joined {
        HStack(spacing: 6) {
          ForEach(MyCrewChipType.allCases, id: \.self) { chip in
            MyCrewChipView(title: chip.title, isSelected: modelData.selectedChip == chip) {
              Task { await modelData.select(chip) }
            }
          }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 16)
      }
    }
    .background(Asset.Colors.neutralWhite.color)
  }

  @ViewBuilder
  private func content() -> some View {
    switch modelData.selectedTab {
    case .joined:
      if modelData.hasLoadedItems, modelData.items.isEmpty {
        emptyText(modelData.selectedChip.emptyText)
      }
      ForEach(modelData.items) { item in
        MyCrewCardView(
          item: item,
          onTap: { push(MyCrewCardNavigation.detailRoute(for: item)) },
          onAction: { handle($0, item: item) }
        )
        .padding(.horizontal, 20)
        .padding(.bottom, 12)
        .task {
          await modelData.loadMoreIfNeeded(current: item)
        }
      }
    case .myReport:
      reportListTopSpacing()
      if reportsModelData.hasLoadedMyReports, reportsModelData.myReports.isEmpty {
        emptyText(L10n.crewMycrewEmptyMyReport)
      }
      ForEach(reportsModelData.myReports, id: \.id) { report in
        MyCrewMyReportCardView(report: report) {
          push(.crewMemberReport(scheduleID: report.crewScheduleId, reportID: report.id))
        }
        .padding(.horizontal, 20)
        .padding(.bottom, 12)
        .task {
          await reportsModelData.loadMoreMyReportsIfNeeded(current: report)
        }
      }
    case .leaderReport:
      reportListTopSpacing()
      if reportsModelData.hasLoadedLeaderReports, reportsModelData.leaderReports.isEmpty {
        emptyText(L10n.crewMycrewEmptyLeaderReport)
      }
      ForEach(reportsModelData.leaderReports, id: \.id) { report in
        MyCrewLeaderReportCardView(report: report) {
          push(.crewLeaderReport(scheduleID: report.crewScheduleId, reportID: report.id))
        }
        .padding(.horizontal, 20)
        .padding(.bottom, 12)
        .task {
          await reportsModelData.loadMoreLeaderReportsIfNeeded(current: report)
        }
      }
    }
  }

  /// 보고서 탭에는 칩 줄이 없어 탭과 첫 카드 사이를 띄운다.
  private func reportListTopSpacing() -> some View {
    Color.clear
      .frame(height: 16)
  }

  private func emptyText(_ text: String) -> some View {
    Text(text)
      .fonts(.bodySmallMedium)
      .foregroundStyle(Asset.Colors.neutralSubtler.color)
      .frame(maxWidth: .infinity)
      .padding(.vertical, 60)
  }

  private func handle(_ action: CrewCardActionType, item: MyCrewCardItem) {
    if action == .cancelApply {
      confirmCancelApply(item)
      return
    }
    guard let route = MyCrewCardNavigation.route(for: action, item: item, isInMyCrew: true) else { return }
    push(route)
  }

  /// C4-2 신청 취소: 결제 전이라 바로 취소되고, 취소/환불 칩으로 바꿔 '내가 취소' 카드를 보여준다.
  private func confirmCancelApply(_ item: MyCrewCardItem) {
    CrewAlert.choose(
      title: L10n.crewCancelApplyTitle,
      description: L10n.crewCancelApplyDesc,
      confirmTitle: L10n.crewActionCancelApply
    ) {
      Task {
        switch await modelData.cancelApply(item) {
        case .cancelled:
          MercuryToast.shared.present(title: L10n.crewCancelApplyDoneToast, toastType: .common)
          await modelData.showCancelRecords()
        case .notCancellable:
          CrewAlert.confirm(title: L10n.crewCancelUnableTitle, description: L10n.crewCancelUnableDesc) {
            Task { await modelData.refresh() }
          }
        case .none:
          break
        }
      }
    }
  }

  private func push(_ route: ReportRoute.Route) {
    coordinator.push(.report(ReportRoute(route: route)))
  }
}
