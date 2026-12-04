//
//  CrewLeaderProfileView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import AppFoundation
import Domain
import Router
import UIComponent

/// 크루장 프로필 (B2). 탭: 모집중, 완료된 임장(B2-1), 리뷰(B2-2).
/// 내 프로필이면 아직 답글이 없는 리뷰에 '답글 달기' 가 붙고 화면 아래 입력 줄에서 쓴다.
struct CrewLeaderProfileView: View {
  @EnvironmentObject private var coordinator: NavigationCoordinator<FeatureRoute>
  @Environment(\.openURL) private var openURL
  @State private var modelData: CrewLeaderProfileModelData
  @FocusState private var isReplyFocused: Bool

  init(
    leaderUserID: Int,
    opensReviews: Bool,
    crewLeaderUsecase: CrewLeaderUsecasable,
    reviewUsecase: CrewReviewUsecasable
  ) {
    self.modelData = CrewLeaderProfileModelData(
      leaderUserID: leaderUserID,
      opensReviews: opensReviews,
      crewLeaderUsecase: crewLeaderUsecase,
      reviewUsecase: reviewUsecase
    )
  }

  var body: some View {
    VStack(spacing: .zero) {
      navigationBar()

      if let leader = modelData.leader {
        content(leader: leader)

        if let replyTarget = modelData.replyTarget {
          CrewComposerBarView(
            title: L10n.crewCommentReplyTo(replyTarget.nickname ?? ""),
            text: $modelData.replyText,
            placeholder: L10n.crewCommentReplyPlaceholder,
            buttonTitle: L10n.crewCommentSubmit,
            canSubmit: modelData.canSubmitReply,
            focus: $isReplyFocused,
            onClose: {
              isReplyFocused = false
              modelData.cancelReply()
            },
            onSubmit: {
              Task {
                await modelData.submitReply()
                if modelData.replyTarget == nil {
                  isReplyFocused = false
                }
              }
            }
          )
          .transition(.move(edge: .bottom).combined(with: .opacity))
        }
      } else {
        Spacer(minLength: 0)
      }
    }
    .animation(.snappy(duration: 0.2), value: modelData.replyTarget?.id)
    .background(Asset.Colors.neutralWhite.color)
    .navigationBarBackButtonHidden()
    .loading(modelData.isLoading)
    .alert(error: $modelData.error) {
      // 프로필을 처음부터 받지 못했으면 보여줄 내용이 없어 화면을 닫는다.
      if modelData.leader == nil {
        coordinator.pop()
      }
    }
    .onChange(of: modelData.replyTarget?.id) { _, id in
      isReplyFocused = id != nil
    }
    .task {
      await modelData.onAppear()
    }
  }

  // MARK: - private method

  private func navigationBar() -> some View {
    MercuryNavigationBar(
      leftButtons: {
        Button {
          coordinator.pop()
        } label: {
          Asset.Images.arrowLeft.image
        }
      },
      rightButtons: {
        if let leader = modelData.leader, let shareURL = modelData.shareURL {
          ShareLink(item: shareURL, message: Text(leader.name ?? "")) {
            Asset.Images.export.image
              .resizable()
              .frame(width: 24, height: 24)
          }
        }
      }
    )
  }

  private func content(leader: CrewLeaderInfo) -> some View {
    ScrollView(.vertical) {
      LazyVStack(alignment: .leading, spacing: .zero, pinnedViews: [.sectionHeaders]) {
        CrewLeaderProfileHeaderView(leader: leader) { link in
          guard let url = URL(string: link.url) else { return }
          openURL(url)
        }

        Rectangle()
          .fill(Asset.Colors.neutralWeak.color)
          .frame(height: 10)

        Section {
          sectionContent(leaderName: leader.name ?? "")
        } header: {
          UnderlineTabBar(
            tabs: CrewLeaderProfileSectionType.allCases,
            selected: Binding(
              get: { modelData.selectedSection },
              set: { section in
                Task { await modelData.select(section) }
              }
            ),
            title: { $0.title }
          )
          .background(Asset.Colors.neutralWhite.color)
        }
      }
      .padding(.bottom, 24)
      // 입력 칸 밖을 누르면 키보드를 내린다.
      .contentShape(Rectangle())
      .onTapGesture {
        isReplyFocused = false
      }
    }
    .scrollDismissesKeyboard(.interactively)
    .refreshable {
      await modelData.refresh()
    }
  }

  @ViewBuilder
  private func sectionContent(leaderName: String) -> some View {
    ForEach(modelData.rows) { row in
      rowView(row, leaderName: leaderName)
    }

    if modelData.isLoadingMore {
      ProgressView()
        .frame(maxWidth: .infinity)
        .padding(.vertical, 16)
    }
  }

  /// 모집중 카드는 크루 상세로, 완료된 임장 카드는 상세의 보고서 탭으로 간다.
  @ViewBuilder
  private func rowView(_ row: CrewLeaderProfileRowType, leaderName: String) -> some View {
    switch row {
    case .empty(let section):
      emptyText(section.emptyText)
    case .crew(let schedule, let section):
      Button {
        let route: ReportRoute.Route = section == .completed
          ? .crewDetailReport(scheduleID: schedule.id)
          : .crewDetail(scheduleID: schedule.id)
        coordinator.push(.report(ReportRoute(route: route)))
      } label: {
        ReportCrewItemView(item: ReportCrewItem(schedule: schedule))
      }
      .buttonStyle(.plain)
      .padding(.horizontal, 20)
      .padding(.top, 12)
      .onAppear {
        Task { await modelData.loadMoreIfNeeded(afterItemID: schedule.id) }
      }
    case .review(let review):
      CrewLeaderReviewRowView(
        review: review,
        leaderName: leaderName,
        showsReplyAction: modelData.isMyProfile && review.leaderReply == nil
      ) {
        modelData.startReply(to: review)
      }
      .padding(.horizontal, 20)
      .padding(.top, 20)
      .onAppear {
        Task { await modelData.loadMoreIfNeeded(afterItemID: review.id) }
      }
    }
  }

  private func emptyText(_ text: String) -> some View {
    Text(text)
      .fonts(.bodySmallMedium)
      .foregroundStyle(Asset.Colors.neutralSubtler.color)
      .frame(maxWidth: .infinity)
      .padding(.top, 60)
  }
}
