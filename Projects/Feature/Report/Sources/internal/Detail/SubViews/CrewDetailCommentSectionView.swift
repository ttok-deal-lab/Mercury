//
//  CrewDetailCommentSectionView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import UIComponent

/// 댓글: '댓글 n' 과 전체보기, 입력 칸, 최근 댓글 미리보기.
/// 입력 칸이나 전체보기를 누르면 댓글 전체 화면(B1-3)에서 쓰고 본다. ⋯ 메뉴는 여기서도 바로 동작한다.
struct CrewDetailCommentSectionView: View {

  let modelData: CrewCommentListModelData
  let context: CrewCommentViewerContext
  /// 댓글 전체 화면을 연다. true 면 입력 칸에 바로 커서를 둔다.
  let onOpenList: (_ focusesInput: Bool) -> Void

  var body: some View {
    VStack(alignment: .leading, spacing: .zero) {
      header()

      inputButton()

      ForEach(modelData.previewComments) { comment in
        CrewCommentRowView(
          comment: comment,
          context: modelData.context,
          menuCommentID: modelData.menu?.comment.id,
          onMore: { modelData.openMenu(for: $0) }
        )
        .padding(.top, 24)
      }
    }
    .padding(.horizontal, 20)
    .padding(.bottom, 24)
    .onChange(of: context, initial: true) { _, context in
      modelData.context = context
    }
    .task {
      await modelData.onAppear()
    }
  }

  // MARK: - private method

  private func header() -> some View {
    HStack(alignment: .firstTextBaseline, spacing: 4) {
      Text(L10n.crewDetailTabComment)
        .fonts(.titleMediumBold)
        .foregroundStyle(Asset.Colors.neutral.color)

      if modelData.totalCount > 0 {
        Text("\(modelData.totalCount)")
          .fonts(.titleMediumBold)
          .foregroundStyle(Asset.Colors.neutral.color)
      }

      Spacer(minLength: 8)

      if modelData.totalCount > 0 {
        Button {
          onOpenList(false)
        } label: {
          Text(L10n.crewCommentViewAll)
            .fonts(.bodyMicroRegular)
            .foregroundStyle(Asset.Colors.neutralSubtler.color)
            .padding(.vertical, 4)
            .contentShape(Rectangle())
        }
      }
    }
    .padding(.top, 24)
    .padding(.bottom, 20)
  }

  /// 크루장이 나를 차단했으면 입력 칸 대신 쓸 수 없는 이유를 보여준다.
  private func inputButton() -> some View {
    let isBlocked = modelData.context.isBlockedByLeader
    return Button {
      onOpenList(true)
    } label: {
      Text(isBlocked ? L10n.crewCommentBlocked : L10n.crewDetailCommentPlaceholder)
        .fonts(.bodyMediumMedium)
        .foregroundStyle(Asset.Colors.neutralSubtle.color)
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 16)
        .frame(height: 46)
        .background(Asset.Colors.neutralLight.color)
        .clipShape(RoundedRectangle(cornerRadius: 10))
    }
    .disabled(isBlocked)
  }
}
