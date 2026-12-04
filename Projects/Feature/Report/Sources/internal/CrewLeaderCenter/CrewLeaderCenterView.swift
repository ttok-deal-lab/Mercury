//
//  CrewLeaderCenterView.swift
//  Report
//
//  Created by 최수훈 on 11/2/26.
//

import SwiftUI

import AppFoundation
import Domain
import Router
import UIComponent

/// 크루장 센터 (D4, 피그마 v10)
struct CrewLeaderCenterView: View {
  @EnvironmentObject private var coordinator: NavigationCoordinator<FeatureRoute>
  @State private var modelData: CrewLeaderCenterModelData

  init(
    crewLeaderUsecase: CrewLeaderUsecasable,
    crewUsecases: ReportCrewUsecases,
    initialFilter: CrewLeaderCenterFilterType = .recruiting
  ) {
    self.modelData = CrewLeaderCenterModelData(
      crewLeaderUsecase: crewLeaderUsecase,
      crewUsecases: crewUsecases,
      initialFilter: initialFilter
    )
  }

  var body: some View {
    VStack(spacing: .zero) {
      MercuryNavigationBar(L10n.reportLeaderCenterTitle, titleFont: .bodyLargeBold) {
        Button {
          coordinator.pop()
        } label: {
          Asset.Images.arrowLeft.image
        }
      }

      ScrollView(.vertical) {
        LazyVStack(spacing: .zero) {
          CrewLeaderCenterProfileView(
            name: modelData.leaderName,
            imageURL: modelData.leaderInfo?.profileImageURL,
            ratingText: modelData.ratingText,
            activeCount: modelData.activeCount,
            onTapProfile: {
              guard let userID = modelData.leaderInfo?.userId else { return }
              push(.crewLeaderProfile(leaderUserID: userID))
            },
            onEditProfile: { push(.crewLeaderProfileEdit) }
          )

          divider()

          VStack(spacing: .zero) {
            CrewLeaderCenterMenuRowView(title: L10n.reportLeaderCenterTemplate, value: modelData.templateCountText) {
              push(.crewIntroTemplates)
            }
            CrewLeaderCenterMenuRowView(title: L10n.reportLeaderCenterSettlement, value: modelData.settlementText) {
              push(.crewLeaderSettlements)
            }
            // 받은 리뷰 → 크루장 프로필의 리뷰 탭(B2-2)에서 답글을 단다.
            CrewLeaderCenterMenuRowView(title: L10n.reportLeaderCenterReviews, value: "\(modelData.reviewCount)") {
              guard let userID = modelData.leaderInfo?.userId else { return }
              push(.crewLeaderProfile(leaderUserID: userID, opensReviews: true))
            }
          }

          divider()

          myCrewSection()
        }
      }

      CrewBottomButtonBarView {
        CrewButtonView(title: L10n.reportLeaderBannerButton) {
          push(.crewCreate(scheduleID: nil))
        }
      }
    }
    .background(Asset.Colors.neutralWhite.color)
    .navigationBarBackButtonHidden()
    .loading(modelData.isLoading)
    .alert(error: $modelData.error)
    .task {
      await modelData.onAppear()
    }
    // 모집 관리에서 크루를 취소하고 돌아오면 '취소' 칩으로 바꿔 그 카드를 보여준다 (E6-3 → D4).
    .onReceive(NotificationCenter.default.publisher(for: .crewScheduleDidCancel)) { _ in
      Task { await modelData.showCancelled() }
    }
  }

  // MARK: - private method

  private func push(_ route: ReportRoute.Route) {
    coordinator.push(.report(ReportRoute(route: route)))
  }

  private func confirmDeleteDraft(_ id: Int) {
    MercuryAlert.shared.present(
      type: .cancallable(
        information: AlertCancellableInformation(
          title: L10n.crewCreateDeleteTitle,
          description: L10n.crewCreateDeleteDesc,
          confirmButtonTitle: L10n.crewCreateDelete,
          cancelButtonTitle: L10n.commonClose,
          onConfirm: {
            Task { await modelData.deleteDraft(id: id) }
          },
          onCancel: { }
        )
      )
    )
  }

  private func divider() -> some View {
    Rectangle()
      .fill(Asset.Colors.neutralWeak.color)
      .frame(height: 10)
  }

  @ViewBuilder
  private func myCrewSection() -> some View {
    VStack(alignment: .leading, spacing: 21) {
      Text(L10n.crewLeaderCenterMyCrews)
        .fonts(.titleMediumBold)
        .foregroundStyle(Asset.Colors.neutral.color)
        .padding(.horizontal, 20)

      ScrollView(.horizontal) {
        HStack(spacing: 6) {
          ForEach(CrewLeaderCenterFilterType.allCases, id: \.self) { filter in
            ReportCrewFilterChipView(
              title: [filter.title, modelData.count(for: filter).map(String.init)].compactMap { $0 }.joined(separator: " "),
              isSelected: modelData.selectedFilter == filter,
              showsChevron: false,
              titleFont: .bodyMiniRegular
            ) {
              Task { await modelData.select(filter) }
            }
          }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 1)
      }
      .scrollIndicators(.hidden)

      if modelData.items.isEmpty, !modelData.isLoading {
        Text(L10n.reportLeaderCenterEmpty)
          .fonts(.bodySmallMedium)
          .foregroundStyle(Asset.Colors.neutralSubtler.color)
          .frame(maxWidth: .infinity)
          .padding(.vertical, 40)
      }
    }
    .padding(.top, 24)
    // 피그마: 칩과 첫 카드 사이 4
    .padding(.bottom, 4)

    // 작성 중은 이어서 작성, 임장 완료는 크루장 보고서(없으면 등록 E7), 그 밖은 모집 관리(E6-1, E6-2, E6-8)로 간다.
    ForEach(modelData.items) { item in
      Group {
        if item.status == .draft {
          // 작성 중 크루는 이어서 작성하고, 오른쪽 아래에서 지운다.
          ReportCrewItemView(item: item, footer: .draft)
            .contentShape(Rectangle())
            .onTapGesture {
              push(.crewCreate(scheduleID: item.id))
            }
            .overlay(alignment: .bottomTrailing) {
              Button {
                confirmDeleteDraft(item.id)
              } label: {
                Text(L10n.crewCreateDelete)
                  .fonts(.bodyMicroRegular)
                  .foregroundStyle(Asset.Colors.neutralSubtler.color)
                  .padding(16)
              }
            }
        } else {
          Button {
            if item.status == .completed {
              Task {
                // 올린 보고서가 하나면 그 판매 현황(C7-2), 여럿이면 크루의 보고서 탭에서 고르고, 아직이면 등록(E7)
                let reportIDs = await modelData.leaderReportIDs(scheduleID: item.id)
                switch reportIDs.count {
                case 0: push(.crewLeaderReportRegister(scheduleID: item.id))
                case 1: push(.crewLeaderReport(scheduleID: item.id, reportID: reportIDs[0]))
                default: push(.crewDetailReport(scheduleID: item.id))
                }
              }
            } else {
              push(.crewManage(scheduleID: item.id))
            }
          } label: {
            ReportCrewItemView(item: item, footer: .crewMember)
          }
        }
      }
      .padding(.horizontal, 20)
      .padding(.bottom, 12)
      .task {
        await modelData.loadNextPageIfNeeded(currentItem: item)
      }
    }
  }
}
