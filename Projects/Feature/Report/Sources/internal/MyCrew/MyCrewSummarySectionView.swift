//
//  MyCrewSummarySectionView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import AppFoundation
import Domain
import Router
import UIComponent

/// 임장크루 탭 위쪽 '참여 중인 크루 n' (C1). 맨 앞 카드 1개와 '내 크루'(C2-1) 이동. 진행 중인 크루가 없으면 섹션이 없다.
struct MyCrewSummarySectionView: View {
  @EnvironmentObject private var coordinator: NavigationCoordinator<FeatureRoute>
  @State private var modelData: MyCrewSummaryModelData

  init(crewMatchUsecase: CrewMatchUsecasable) {
    self.modelData = MyCrewSummaryModelData(crewMatchUsecase: crewMatchUsecase)
  }

  var body: some View {
    VStack(spacing: .zero) {
      if let item = modelData.firstItem {
        VStack(alignment: .leading, spacing: 20) {
          header()

          MyCrewCardView(
            item: item,
            onTap: { push(MyCrewCardNavigation.detailRoute(for: item)) },
            onAction: { handle($0, item: item) }
          )
        }
        .padding(.horizontal, 20)
        .padding(.top, 24)
        .padding(.bottom, 24)
      }
    }
    .loading(modelData.isLoading)
    .alert(error: $modelData.error)
    .onReceive(NotificationCenter.default.publisher(for: .crewMatchDidCancel)) { _ in
      Task { await modelData.load() }
    }
    // 신청, 결제, 취소 뒤 탭으로 돌아오면 다시 받는다.
    .task {
      await modelData.load()
    }
  }

  // MARK: - private method

  private func header() -> some View {
    HStack(alignment: .firstTextBaseline) {
      Text("\(L10n.crewMycrewInProgress) \(modelData.inProgressCount)")
        .foregroundStyle(Asset.Colors.neutral.color)

      Spacer(minLength: 8)

      Button {
        push(.myCrew)
      } label: {
        Text(L10n.crewMycrewTitle)
          .fonts(.bodyMicroRegular)
          .foregroundStyle(Asset.Colors.neutralSubtler.color)
      }
    }
    .fonts(.titleMediumBold)
  }

  private func handle(_ action: CrewCardActionType, item: MyCrewCardItem) {
    if action == .cancelApply {
      confirmCancelApply(item)
      return
    }
    guard let route = MyCrewCardNavigation.route(for: action, item: item, isInMyCrew: false) else { return }
    push(route)
  }

  /// C4-2 신청 취소 뒤 내 크루 취소/환불(C2-3)로 보내 '내가 취소' 카드를 보여준다.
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
          await modelData.load()
          push(.myCrewCancelRecords)
        case .notCancellable:
          CrewAlert.confirm(title: L10n.crewCancelUnableTitle, description: L10n.crewCancelUnableDesc) {
            Task { await modelData.load() }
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
