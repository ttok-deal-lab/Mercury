//
//  CrewNoticeListView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import AppFoundation
import Domain
import Router
import UIComponent

/// 크루장 공지 전체 (C3-1). 자동 공지와 크루장 공지를 최신순으로 보여준다.
/// 보는 사람이 그 크루의 크루장이면 크루장 공지마다 ⋯ 로 고치거나(E6-4) 지운다. 자동 공지는 그대로 둔다.
struct CrewNoticeListView: View {
  @EnvironmentObject private var coordinator: NavigationCoordinator<FeatureRoute>
  @State private var modelData: CrewNoticeListModelData

  init(scheduleID: Int, crewNoticeUsecase: CrewNoticeUsecasable, crewScheduleUsecase: CrewScheduleUsecasable? = nil) {
    self.modelData = CrewNoticeListModelData(
      scheduleID: scheduleID,
      crewNoticeUsecase: crewNoticeUsecase,
      crewScheduleUsecase: crewScheduleUsecase
    )
  }

  var body: some View {
    VStack(spacing: .zero) {
      MercuryNavigationBar(L10n.crewNoticeTitle, titleFont: .bodyLargeBold) {
        Button {
          coordinator.pop()
        } label: {
          Asset.Images.arrowLeft.image
        }
      }

      ScrollView(.vertical) {
        if modelData.hasLoaded, modelData.notices.isEmpty {
          emptyView()
        } else {
          noticeList()
        }
      }
      .refreshable {
        await modelData.refresh()
      }
    }
    .background(Asset.Colors.neutralWhite.color)
    .navigationBarBackButtonHidden()
    .loading(modelData.isLoading)
    .alert(error: $modelData.error) {
      if !modelData.hasLoaded {
        coordinator.pop()
      }
    }
    .onChange(of: modelData.isForbidden) { _, isForbidden in
      guard isForbidden else { return }
      presentForbiddenAlert()
    }
    .task {
      await modelData.onAppear()
    }
  }

  // MARK: - private method

  private func noticeList() -> some View {
    LazyVStack(spacing: .zero) {
      ForEach(modelData.notices) { notice in
        HStack(alignment: .top, spacing: 8) {
          Button {
            withAnimation(.easeInOut(duration: 0.2)) {
              modelData.toggleExpanded(notice)
            }
          } label: {
            CrewNoticeRowView(notice: notice, isExpanded: modelData.isExpanded(notice))
          }
          .buttonStyle(.plain)

          if modelData.canManage(notice) {
            noticeMenu(notice)
              .padding(.top, 18)
          }
        }
        .overlay(alignment: .bottom) {
          if notice.id != modelData.notices.last?.id {
            Rectangle()
              .fill(Asset.Colors.neutralWeak.color)
              .frame(height: 1)
          }
        }
        .task {
          await modelData.loadMoreIfNeeded(current: notice)
        }
      }
    }
    .padding(.horizontal, 20)
  }

  /// 크루장 공지 ⋯ : 수정(쓴 글로 채운 E6-4), 삭제(확인 팝업)
  private func noticeMenu(_ notice: CrewScheduleNotice) -> some View {
    Menu {
      Button(L10n.crewCommentEdit) {
        coordinator.push(
          .report(ReportRoute(route: .crewNoticeWrite(scheduleID: modelData.scheduleID, noticeID: notice.id, content: notice.content)))
        )
      }
      Button(L10n.crewCommentDelete, role: .destructive) {
        confirmDelete(notice)
      }
    } label: {
      Image(systemName: "ellipsis")
        .rotationEffect(.degrees(90))
        .font(.system(size: 14, weight: .semibold))
        .foregroundStyle(Asset.Colors.neutralSubtle.color)
        .frame(width: 24, height: 24)
    }
    .accessibilityIdentifier("crewNoticeListMenu")
  }

  private func confirmDelete(_ notice: CrewScheduleNotice) {
    MercuryAlert.shared.present(
      type: .cancallable(
        information: AlertCancellableInformation(
          title: L10n.crewManageNoticeDeleteTitle,
          description: L10n.crewManageNoticeDeleteDesc,
          confirmButtonTitle: L10n.crewCommentDelete,
          cancelButtonTitle: L10n.commonClose,
          onConfirm: {
            Task { await modelData.delete(notice) }
          },
          onCancel: { }
        )
      )
    )
  }

  private func emptyView() -> some View {
    Text(L10n.crewNoticeEmpty)
      .fonts(.bodySmallMedium)
      .foregroundStyle(Asset.Colors.neutralSubtler.color)
      .frame(maxWidth: .infinity)
      .padding(.top, 120)
  }

  /// 참가를 취소했거나 크루가 끝나 볼 수 없게 된 경우. 확인을 누르면 상세로 돌아간다.
  private func presentForbiddenAlert() {
    MercuryAlert.shared.present(
      type: .confirmable(
        information: AlertConfirmInformation(
          title: L10n.crewNoticeForbiddenTitle,
          description: L10n.crewNoticeForbiddenDesc,
          confirmButtonTitle: L10n.commonConfirm,
          onConfirm: {
            coordinator.pop()
          }
        )
      )
    )
  }
}
