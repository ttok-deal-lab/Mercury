//
//  CrewDetailView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import AppFoundation
import Domain
import Router
import UIComponent

/// 크루 상세 (B1, B1-2).
/// 골격은 모든 상태가 같다: 이미지 → 상세정보 → 탭 → 크루 소개 → 크루장 → 대상 물건 → 보고서 → 댓글.
/// 큰 라벨, 가격정보 보조 문구, 하단 버튼만 상태에 따라 바뀐다.
struct CrewDetailView: View {
  @EnvironmentObject private var coordinator: NavigationCoordinator<FeatureRoute>
  @State private var modelData: CrewDetailModelData
  @State private var selectedSection: CrewDetailSectionType = .intro
  /// 본문의 탭 줄이 화면 위로 지나가면 상단에 고정해 보여준다.
  @State private var isTabBarPinned = false
  /// 고정된 탭 줄 아래로 시작점이 지나간 섹션
  @State private var passedSections: Set<CrewDetailSectionType> = []
  /// 탭을 눌러 스크롤하는 동안에는 스크롤 위치로 선택 탭을 바꾸지 않는다.
  @State private var isScrollingToSection = false
  @State private var scrollLockTask: Task<Void, Never>?
  @State private var viewportHeight: CGFloat = 0
  /// 댓글 미리보기와 ⋯ 메뉴 (B1-3 과 같은 동작)
  @State private var commentPreview: CrewCommentListModelData
  private let crewUsecases: ReportCrewUsecases
  /// 처음 열 때 보여줄 섹션 (크루장 프로필의 완료된 임장 카드는 보고서)
  private let initialSection: CrewDetailSectionType
  @State private var hasShownInitialSection = false

  private static let scrollSpace = "crewDetailScroll"
  private static let tabBarHeight: CGFloat = 50

  init(
    scheduleID: Int,
    crewScheduleUsecase: CrewScheduleUsecasable,
    crewUsecases: ReportCrewUsecases,
    initialSection: CrewDetailSectionType = .intro
  ) {
    self.modelData = CrewDetailModelData(scheduleID: scheduleID, crewScheduleUsecase: crewScheduleUsecase)
    self.crewUsecases = crewUsecases
    self.initialSection = initialSection
    self.commentPreview = CrewCommentListModelData(
      scheduleID: scheduleID,
      loadsViewer: false,
      crewScheduleUsecase: crewScheduleUsecase,
      commentUsecase: crewUsecases.comment,
      communityUsecase: crewUsecases.community
    )
  }

  var body: some View {
    VStack(spacing: .zero) {
      navigationBar()

      if let schedule = modelData.schedule, let status = modelData.displayStatus {
        content(schedule: schedule, status: status)

        CrewDetailBottomBarView(
          action: modelData.bottomAction,
          onPrimary: handlePrimaryAction,
          onSecondary: handleSecondaryAction
        )
      } else {
        Spacer(minLength: 0)
      }
    }
    .background(Asset.Colors.neutralWhite.color)
    .navigationBarBackButtonHidden()
    .crewCommentActions(commentPreview, communityUsecase: crewUsecases.community)
    .loading(modelData.isLoading)
    .alert(error: $modelData.error) {
      // 처음부터 불러오지 못했으면 보여줄 내용이 없어 화면을 닫는다.
      if modelData.schedule == nil {
        coordinator.pop()
      }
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
        if let schedule = modelData.schedule, let shareURL = modelData.shareURL {
          ShareLink(item: shareURL, message: Text(schedule.title)) {
            Asset.Images.export.image
              .resizable()
              .frame(width: 24, height: 24)
          }
        }
      }
    )
  }

  private func content(schedule: CrewSchedule, status: CrewMemberDisplayStatusType) -> some View {
    ScrollViewReader { proxy in
      ScrollView(.vertical) {
        VStack(alignment: .leading, spacing: .zero) {
          CrewDetailImagePagerView(imageURLs: schedule.properties.map(\.pictureURL))

          CrewDetailHeaderView(schedule: schedule, status: status, countdown: modelData.countdown)
            .padding(.horizontal, 20)
            .padding(.top, 20)

          if !schedule.properties.isEmpty {
            CrewDetailPropertySummaryView(properties: schedule.properties, onSelect: openProperty)
              .padding(.top, 16)
          }

          CrewDetailPriceInfoView(schedule: schedule, status: status)
            .padding(.horizontal, 20)
            .padding(.top, 16)
            .padding(.bottom, 20)

          tabBar(proxy: proxy)
            .onGeometryChange(for: Bool.self) { geometry in
              geometry.frame(in: .named(Self.scrollSpace)).minY <= 0
            } action: { isPinned in
              isTabBarPinned = isPinned
            }

          sections(schedule: schedule)
        }
      }
      .coordinateSpace(.named(Self.scrollSpace))
      .refreshable {
        await modelData.refresh()
      }
      .onGeometryChange(for: CGFloat.self) { geometry in
        geometry.size.height
      } action: { height in
        viewportHeight = height
      }
      .overlay(alignment: .top) {
        if isTabBarPinned {
          tabBar(proxy: proxy)
            .background(Asset.Colors.neutralWhite.color)
        }
      }
      .task {
        await showInitialSectionIfNeeded(proxy: proxy)
      }
    }
  }

  /// 다른 섹션에서 시작해야 하면 처음 한 번만 그 섹션으로 내린다. 화면 높이를 잰 뒤에 내려야 탭 줄 아래에 맞는다.
  private func showInitialSectionIfNeeded(proxy: ScrollViewProxy) async {
    guard initialSection != .intro, !hasShownInitialSection else { return }
    hasShownInitialSection = true
    try? await Task.sleep(for: .milliseconds(300))
    scroll(to: initialSection, proxy: proxy)
  }

  @ViewBuilder
  private func sections(schedule: CrewSchedule) -> some View {
    anchor(.intro)
    CrewDetailIntroSectionView(schedule: schedule)

    CrewDetailDividerView()
    CrewDetailLeaderSectionView(leader: schedule.leader, intro: schedule.leaderIntro) {
      coordinator.push(.report(ReportRoute(route: .crewLeaderProfile(leaderUserID: schedule.crewLeaderUserId))))
    }

    if modelData.hasTarget {
      CrewDetailDividerView()
      anchor(.property)
      CrewDetailPropertySectionView(
        properties: schedule.properties,
        targetNote: schedule.targetNote,
        onSelect: openProperty
      )
    }

    CrewDetailDividerView()
    anchor(.report)
    CrewDetailReportSectionView()

    CrewDetailDividerView()
    anchor(.comment)
    CrewDetailCommentSectionView(
      modelData: commentPreview,
      context: CrewCommentViewerContext(schedule: schedule)
    ) { focusesInput in
      coordinator.push(.report(ReportRoute(route: .crewComments(scheduleID: schedule.id, focusesInput: focusesInput))))
    }
  }

  /// 섹션이 시작하는 자리를 나타내는 높이 없는 표시.
  /// 탭을 누르면 이 자리가 고정된 탭 줄 바로 아래에 오고, 스크롤로 지나가면 그 탭이 선택된다.
  private func anchor(_ section: CrewDetailSectionType) -> some View {
    Color.clear
      .frame(height: 0)
      .id(section)
      .onGeometryChange(for: Bool.self) { geometry in
        geometry.frame(in: .named(Self.scrollSpace)).minY <= Self.tabBarHeight + 1
      } action: { isPassed in
        if isPassed {
          passedSections.insert(section)
        } else {
          passedSections.remove(section)
        }
        guard !isScrollingToSection else { return }
        selectedSection = modelData.sections.last(where: passedSections.contains) ?? .intro
      }
  }

  private func tabBar(proxy: ScrollViewProxy) -> some View {
    UnderlineTabBar(
      tabs: modelData.sections,
      selected: Binding(
        get: { selectedSection },
        set: { scroll(to: $0, proxy: proxy) }
      ),
      title: { $0.title }
    )
  }

  private func scroll(to section: CrewDetailSectionType, proxy: ScrollViewProxy) {
    selectedSection = section
    isScrollingToSection = true
    // 섹션 시작점이 화면 맨 위가 아니라 고정된 탭 줄 아래에 오게 한다.
    let anchorY = viewportHeight > 0 ? Self.tabBarHeight / viewportHeight : 0
    withAnimation(.snappy) {
      proxy.scrollTo(section, anchor: UnitPoint(x: 0.5, y: anchorY))
    }
    scrollLockTask?.cancel()
    scrollLockTask = Task {
      try? await Task.sleep(for: .milliseconds(500))
      guard !Task.isCancelled else { return }
      isScrollingToSection = false
    }
  }

  private func openProperty(_ property: CrewProperty) {
    coordinator.push(.auctionDetail(AuctionDetailRoute(route: .auctionDetail(auctionID: property.id))))
  }

  private func handlePrimaryAction() {
    switch modelData.bottomAction {
    case .openAlarm, .openAlarmOn:
      Task { await modelData.toggleOpenAlarm() }
    case .writeReview, .editReview:
      openReview()
    case .apply, .payOrCancelApply, .cancelJoin, .submitReport:
      // 참가 신청(B3), 결제(B4), 참가 취소(C4-1), 보고서 제출(C6) 화면이 생기면 연결한다.
      break
    case .none, .seatFull, .recruitClosed, .blocked:
      break
    }
  }

  /// 리뷰를 아직 안 썼으면 작성(C9), 썼으면 쓴 리뷰 수정(C9-1). 돌아오면 상세를 다시 받아 버튼이 바뀐다.
  private func openReview() {
    guard let schedule = modelData.schedule, let viewer = schedule.viewer else { return }
    if viewer.isReviewWritten, let reviewID = viewer.reviewId {
      coordinator.push(.report(ReportRoute(route: .crewReviewEdit(scheduleID: schedule.id, reviewID: reviewID))))
    } else if let matchID = viewer.match?.matchId {
      coordinator.push(.report(ReportRoute(route: .crewReviewWrite(scheduleID: schedule.id, matchID: matchID))))
    }
  }

  private func handleSecondaryAction() {
    // 결제 대기의 신청 취소(C4-2) 화면이 생기면 연결한다.
  }
}
