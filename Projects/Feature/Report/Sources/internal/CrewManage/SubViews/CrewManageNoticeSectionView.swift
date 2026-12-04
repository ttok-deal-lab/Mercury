//
//  CrewManageNoticeSectionView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import UIComponent

/// 모집 관리의 크루장 공지 섹션: '크루장 공지 n' + 전체보기(C3-1), 가장 최근 공지, 공지 작성 버튼(E6-4).
/// 크루장이 쓴 최근 공지는 오른쪽 ⋮ 에서 고치거나 지운다 (자동 공지는 고칠 수 없다).
struct CrewManageNoticeSectionView: View {

  let count: Int
  let notice: CrewScheduleNotice?
  let leaderName: String?
  let canEdit: Bool
  let canWrite: Bool
  let onSeeAll: () -> Void
  let onWrite: () -> Void
  let onEdit: (CrewScheduleNotice) -> Void
  let onDelete: (CrewScheduleNotice) -> Void

  var body: some View {
    VStack(alignment: .leading, spacing: .zero) {
      CrewManageSectionHeaderView(
        title: [L10n.crewNoticeTitle, count > 0 ? String(count) : nil].compactMap { $0 }.joined(separator: " "),
        onSeeAll: count > 0 ? onSeeAll : nil
      )

      if let notice {
        latestNotice(notice)
          .padding(.top, 22)
      } else {
        Text(L10n.crewNoticeEmpty)
          .fonts(.bodyMiniRegular)
          .foregroundStyle(Asset.Colors.neutralSubtler.color)
          .padding(.top, 22)
      }

      if canWrite {
        writeButton()
          .padding(.top, 21)
      }
    }
  }

  // MARK: - private method

  private func latestNotice(_ notice: CrewScheduleNotice) -> some View {
    VStack(alignment: .leading, spacing: 8) {
      HStack(alignment: .top, spacing: 8) {
        Text(notice.content)
          .fonts(.bodyMediumRegular)
          .foregroundStyle(Asset.Colors.neutral.color)
          .lineLimit(3)
          .frame(maxWidth: .infinity, alignment: .leading)

        if canEdit {
          menu(notice)
        }
      }

      HStack(spacing: 10) {
        Text(authorName(notice))
          .fonts(.bodyMiniMedium)
          .foregroundStyle(Asset.Colors.neutral.color)

        if let createdAt = notice.createdAt {
          Text(CrewFormat.relativeTime(createdAt))
            .fonts(.bodyMiniRegular)
            .foregroundStyle(Asset.Colors.neutralSubtler.color)
        }
      }
    }
  }

  private func menu(_ notice: CrewScheduleNotice) -> some View {
    Menu {
      Button(L10n.crewCommentEdit) {
        onEdit(notice)
      }
      Button(L10n.crewCommentDelete, role: .destructive) {
        onDelete(notice)
      }
    } label: {
      Image(systemName: "ellipsis")
        .rotationEffect(.degrees(90))
        .font(.system(size: 14, weight: .semibold))
        .foregroundStyle(Asset.Colors.neutralSubtle.color)
        .frame(width: 24, height: 24)
    }
    .accessibilityIdentifier("crewManageNoticeMenu")
  }

  /// 자동 공지는 '자동 공지', 크루장 공지는 크루장 이름
  private func authorName(_ notice: CrewScheduleNotice) -> String {
    switch notice.authorType {
    case .system: L10n.crewNoticeAuto
    case .leader: notice.authorName ?? leaderName ?? ""
    }
  }

  private func writeButton() -> some View {
    Button(action: onWrite) {
      HStack(spacing: 6) {
        Asset.Images.edit1.image
          .renderingMode(.template)
          .resizable()
          .frame(width: 16, height: 16)

        Text(L10n.crewManageNoticeWrite)
          .fonts(.bodySmallRegular)
      }
      .foregroundStyle(Asset.Colors.neutral.color)
      .frame(maxWidth: .infinity)
      .frame(height: 44)
      .background(Asset.Colors.neutralWhite.color)
      .clipShape(RoundedRectangle(cornerRadius: 10))
      .overlay {
        RoundedRectangle(cornerRadius: 10)
          .stroke(Asset.Colors.neutralMuted.color, lineWidth: 1)
      }
    }
  }
}
