//
//  CrewCommentListView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import AppFoundation
import Domain
import Router
import UIComponent

/// 댓글 전체 (B1-3). 크루장이 보면 일반 댓글에 '답글 달기' 가 붙는다 (E6-7).
/// 새 댓글은 위 입력 칸에서, 답글과 수정은 화면 아래 입력 줄에서 쓴다.
struct CrewCommentListView: View {
  @EnvironmentObject private var coordinator: NavigationCoordinator<FeatureRoute>
  @State private var modelData: CrewCommentListModelData
  @FocusState private var isDraftFocused: Bool
  @FocusState private var isComposeFocused: Bool
  private let focusesInput: Bool
  private let communityUsecase: CrewCommunityUsecasable

  init(
    scheduleID: Int,
    focusesInput: Bool,
    crewScheduleUsecase: CrewScheduleUsecasable,
    commentUsecase: CrewCommentUsecasable,
    communityUsecase: CrewCommunityUsecasable
  ) {
    self.modelData = CrewCommentListModelData(
      scheduleID: scheduleID,
      loadsViewer: true,
      crewScheduleUsecase: crewScheduleUsecase,
      commentUsecase: commentUsecase,
      communityUsecase: communityUsecase
    )
    self.focusesInput = focusesInput
    self.communityUsecase = communityUsecase
  }

  var body: some View {
    VStack(spacing: .zero) {
      MercuryNavigationBar(L10n.crewDetailTabComment) {
        Button {
          coordinator.pop()
        } label: {
          Asset.Images.arrowLeft.image
        }
      }

      ScrollView(.vertical) {
        LazyVStack(alignment: .leading, spacing: .zero) {
          draftField()
            .padding(.top, 16)

          if modelData.isEmpty {
            Text(L10n.crewCommentEmpty)
              .fonts(.bodySmallMedium)
              .foregroundStyle(Asset.Colors.neutralSubtler.color)
              .frame(maxWidth: .infinity)
              .padding(.top, 60)
          }

          ForEach(modelData.comments) { comment in
            CrewCommentRowView(
              comment: comment,
              context: modelData.context,
              menuCommentID: modelData.menu?.comment.id,
              showsReplyAction: true,
              isReplyTarget: modelData.replyTargetID == comment.id,
              onMore: { modelData.openMenu(for: $0) },
              onReply: { modelData.startReply(to: $0) }
            )
            .padding(.top, 24)
            .onAppear {
              Task { await modelData.loadMoreIfNeeded(after: comment) }
            }
          }

          if modelData.isLoadingMore {
            ProgressView()
              .frame(maxWidth: .infinity)
              .padding(.vertical, 16)
          }
        }
        .padding(.horizontal, 20)
        .padding(.bottom, 24)
        // 입력 칸 밖을 누르면 키보드를 내린다. 버튼은 자기 탭을 먼저 받는다.
        .contentShape(Rectangle())
        .onTapGesture {
          isDraftFocused = false
          isComposeFocused = false
        }
      }
      .scrollDismissesKeyboard(.interactively)
      .refreshable {
        await modelData.refresh()
      }

      if modelData.compose != nil {
        CrewCommentComposerView(
          title: modelData.composeTitle,
          text: $modelData.composeText,
          placeholder: modelData.composePlaceholder,
          buttonTitle: modelData.composeButtonTitle,
          canSubmit: modelData.canSubmitCompose,
          focus: $isComposeFocused,
          onClose: {
            isComposeFocused = false
            modelData.cancelCompose()
          },
          onSubmit: {
            Task {
              await modelData.submitCompose()
              if modelData.compose == nil {
                isComposeFocused = false
              }
            }
          }
        )
        .transition(.move(edge: .bottom).combined(with: .opacity))
      }
    }
    .animation(.snappy(duration: 0.2), value: modelData.compose)
    .background(Asset.Colors.neutralWhite.color)
    .navigationBarBackButtonHidden()
    .loading(modelData.isLoading)
    .crewCommentActions(modelData, communityUsecase: communityUsecase)
    .onChange(of: modelData.compose) { _, compose in
      isComposeFocused = compose != nil
    }
    .task {
      await modelData.onAppear()
      if focusesInput, !modelData.context.isBlockedByLeader {
        isDraftFocused = true
      }
    }
  }

  // MARK: - private method

  /// 크루장이 나를 차단했으면 입력 칸을 막고 그 이유를 보여준다.
  private func draftField() -> some View {
    CrewCommentTextFieldView(
      text: $modelData.draft,
      placeholder: modelData.context.isBlockedByLeader ? L10n.crewCommentBlocked : L10n.crewDetailCommentPlaceholder,
      buttonTitle: L10n.crewCommentSubmit,
      isEnabled: !modelData.context.isBlockedByLeader,
      canSubmit: modelData.canSubmitDraft,
      alwaysShowsButton: false,
      focus: $isDraftFocused,
      onSubmit: {
        Task {
          if await modelData.submitDraft() {
            isDraftFocused = false
          }
        }
      }
    )
  }
}
