//
//  CrewManageView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import AppFoundation
import Domain
import Router
import UIComponent

/// 모집 관리 (E6-1 모집예정·모집중, E6-2 성사·임장 완료, E6-8 크루 취소·미성사).
/// 골격은 같고 큰 라벨, 요약 줄, 크루원 줄의 문구, 공지 섹션, 하단 버튼만 상태에 따라 바뀐다.
/// ⋮ 메뉴(E6-3): 공개 화면 보기(B1), 댓글(E6-7), 모집 취소
struct CrewManageView: View {
  @EnvironmentObject private var coordinator: NavigationCoordinator<FeatureRoute>
  @State private var modelData: CrewManageModelData

  init(scheduleID: Int, crewScheduleUsecase: CrewScheduleUsecasable, crewUsecases: ReportCrewUsecases) {
    self.modelData = CrewManageModelData(
      scheduleID: scheduleID,
      crewScheduleUsecase: crewScheduleUsecase,
      operationUsecase: crewUsecases.operation,
      noticeUsecase: crewUsecases.notice
    )
  }

  var body: some View {
    VStack(spacing: .zero) {
      navigationBar()

      if let schedule = modelData.schedule, let status = modelData.status {
        ScrollView(.vertical) {
          content(schedule: schedule, status: status)
        }
        .refreshable {
          await modelData.refresh()
        }

        bottomBar()
      } else {
        Spacer(minLength: 0)
      }
    }
    .background(Asset.Colors.neutralWhite.color)
    .navigationBarBackButtonHidden()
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
      L10n.crewManageTitle,
      leftButtons: {
        Button {
          coordinator.pop()
        } label: {
          Asset.Images.arrowLeft.image
        }
      },
      rightButtons: {
        if let schedule = modelData.schedule {
          HStack(spacing: 16) {
            if let shareURL = modelData.shareURL {
              ShareLink(item: shareURL, message: Text(schedule.title)) {
                Asset.Images.export.image
                  .resizable()
                  .frame(width: 24, height: 24)
              }
            }
            moreMenu()
          }
        }
      }
    )
  }

  private func moreMenu() -> some View {
    Menu {
      Button(L10n.crewManageMenuPublic) {
        push(.crewDetail(scheduleID: modelData.scheduleID))
      }
      Button(L10n.crewDetailTabComment) {
        push(.crewComments(scheduleID: modelData.scheduleID, focusesInput: false))
      }
      if modelData.canCancel {
        Button(L10n.crewManageMenuCancel) {
          confirmCancel()
        }
      }
    } label: {
      Image(systemName: "ellipsis")
        .rotationEffect(.degrees(90))
        .font(.system(size: 18, weight: .bold))
        .foregroundStyle(Asset.Colors.neutral.color)
        .frame(width: 24, height: 24)
    }
    .accessibilityIdentifier("crewManageMore")
  }

  private func content(schedule: CrewSchedule, status: ReportCrewStatusType) -> some View {
    VStack(alignment: .leading, spacing: .zero) {
      CrewManageHeaderView(schedule: schedule, status: status, countdown: modelData.countdown)
        .padding(.horizontal, 20)
        .padding(.top, 20)

      CrewManageSummaryView(seatText: modelData.seatText, rows: modelData.infoRows)
        .padding(.horizontal, 20)
        .padding(.top, 17)
        .padding(.bottom, 20)

      divider()
      memberSection()

      if modelData.showsNotices {
        divider()
        CrewManageNoticeSectionView(
          count: modelData.noticeCount,
          notice: modelData.latestNotice,
          leaderName: schedule.leader?.leaderName,
          canEdit: modelData.canEditLatestNotice,
          canWrite: modelData.canWriteNotice,
          onSeeAll: { push(.crewNoticeList(scheduleID: modelData.scheduleID)) },
          onWrite: { push(.crewNoticeWrite(scheduleID: modelData.scheduleID)) },
          onEdit: { notice in
            push(.crewNoticeWrite(scheduleID: modelData.scheduleID, noticeID: notice.id, content: notice.content))
          },
          onDelete: confirmDeleteNotice
        )
        .padding(.horizontal, 20)
        .padding(.vertical, 24)
      }

      if modelData.isCancelled {
        divider()
        cancelNotifiedBox()
          .padding(.horizontal, 20)
          .padding(.bottom, 24)
      }
    }
  }

  private func memberSection() -> some View {
    VStack(alignment: .leading, spacing: 24) {
      CrewManageSectionHeaderView(
        title: L10n.reportLeaderCenterCrewMember,
        onSeeAll: modelData.hasMoreMembers ? { push(.crewManageMembers(scheduleID: modelData.scheduleID)) } : nil
      )

      if modelData.memberItems.isEmpty {
        Text(L10n.crewManageMembersEmpty)
          .fonts(.bodyMiniRegular)
          .foregroundStyle(Asset.Colors.neutralSubtler.color)
      } else {
        VStack(spacing: 22) {
          ForEach(modelData.memberItems) { item in
            CrewManageMemberRowView(item: item)
          }
        }
      }
    }
    .padding(.horizontal, 20)
    .padding(.vertical, 24)
  }

  private func divider() -> some View {
    Rectangle()
      .fill(Asset.Colors.neutralWeak.color)
      .frame(height: 10)
  }

  /// 취소된 크루 (E6-8): 크루원에게 취소 알림을 보냈다는 안내
  private func cancelNotifiedBox() -> some View {
    HStack(spacing: 8) {
      Asset.Images.check.image
        .renderingMode(.template)
        .resizable()
        .frame(width: 16, height: 16)
        .foregroundStyle(Asset.Colors.neutralSubtle.color)

      Text(L10n.crewManageCancelNotified)
        .fonts(.bodyMiniRegular)
        .foregroundStyle(Asset.Colors.neutralSubtler.color)

      Spacer(minLength: 0)
    }
    .padding(.leading, 18)
    .padding(.trailing, 16)
    .frame(height: 42)
    .background(Asset.Colors.neutralLight.color)
    .clipShape(RoundedRectangle(cornerRadius: 8))
  }

  @ViewBuilder
  private func bottomBar() -> some View {
    switch modelData.bottomAction {
    case .editPost:
      CrewBottomButtonBarView {
        CrewButtonView(title: L10n.crewActionEditPost) {
          openPostEdit()
        }
      }
    case .complete:
      // 임장 시작 시각이 지나면 버튼이 켜지도록 1분마다 다시 본다.
      TimelineView(.everyMinute) { context in
        let canComplete = modelData.canComplete(now: context.date)
        CrewBottomButtonBarView {
          CrewButtonView(
            title: canComplete ? L10n.crewActionComplete : L10n.crewManageCompleteWait,
            isEnabled: canComplete
          ) {
            complete()
          }
        }
      }
    case .registerReport:
      CrewBottomButtonBarView {
        CrewButtonView(title: L10n.crewActionRegisterReport) {
          push(.crewLeaderReportRegister(scheduleID: modelData.scheduleID))
        }
      }
    case .none, .continueDraft:
      EmptyView()
    }
  }

  /// 임장 전날 0시부터는 수정 화면 대신 잠금 팝업 (E6-3)
  private func openPostEdit() {
    guard !modelData.isEditLocked else {
      CrewEditLockPolicy.presentAlert()
      return
    }
    push(.crewPostEdit(scheduleID: modelData.scheduleID))
  }

  /// 임장 완료 처리 뒤 크루장 보고서 등록(E7)으로 간다.
  private func complete() {
    Task {
      if await modelData.complete() {
        push(.crewLeaderReportRegister(scheduleID: modelData.scheduleID))
      }
    }
  }

  private func confirmCancel() {
    MercuryAlert.shared.present(
      type: .cancallable(
        information: AlertCancellableInformation(
          title: L10n.crewManageCancelTitle,
          // 쉼표가 든 안내라 두 키를 이어 붙인다.
          description: L10n.crewManageCancelDescRefund + ",\n" + L10n.crewManageCancelDescPending,
          confirmButtonTitle: L10n.crewManageMenuCancel,
          cancelButtonTitle: L10n.commonClose,
          onConfirm: {
            Task {
              guard await modelData.cancelRecruit() else { return }
              moveToCenterAfterCancel()
            }
          },
          onCancel: { }
        )
      )
    )
  }

  /// 모집 취소 뒤 크루장 센터 '취소' 칩으로 (E6-3 → D4). 센터가 바로 아래면 닫기만 한다 (센터는 알림을 받아 칩을 바꾼다).
  private func moveToCenterAfterCancel() {
    let centers: [FeatureRoute] = [
      .report(ReportRoute(route: .crewLeaderCenter)),
      .report(ReportRoute(route: .crewLeaderCenterCancelled))
    ]
    // pop 은 다음 실행 주기에 반영되므로 닫기 전에 아래 화면을 본다.
    let isFromCenter = coordinator.rootStack.dropLast().last.map(centers.contains) ?? false
    coordinator.pop()
    if !isFromCenter {
      coordinator.push(.report(ReportRoute(route: .crewLeaderCenterCancelled)))
    }
  }

  private func confirmDeleteNotice(_ notice: CrewScheduleNotice) {
    MercuryAlert.shared.present(
      type: .cancallable(
        information: AlertCancellableInformation(
          title: L10n.crewManageNoticeDeleteTitle,
          description: L10n.crewManageNoticeDeleteDesc,
          confirmButtonTitle: L10n.crewCommentDelete,
          cancelButtonTitle: L10n.commonClose,
          onConfirm: {
            Task { await modelData.deleteNotice(notice) }
          },
          onCancel: { }
        )
      )
    )
  }

  private func push(_ route: ReportRoute.Route) {
    coordinator.push(.report(ReportRoute(route: route)))
  }
}
