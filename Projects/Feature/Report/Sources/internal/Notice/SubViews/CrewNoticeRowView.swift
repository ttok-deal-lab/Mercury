//
//  CrewNoticeRowView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import UIComponent

/// 공지 한 건: 내용, 그 아래 작성자('자동 공지' 또는 크루장 이름)와 지난 시각.
/// 아코디언이라 접으면 내용을 한 줄만 보인다 (공지에는 제목이 없다).
struct CrewNoticeRowView: View {

  let notice: CrewScheduleNotice
  var isExpanded: Bool = true

  var body: some View {
    VStack(alignment: .leading, spacing: 6) {
      HStack(alignment: .top, spacing: 8) {
        Text(notice.content)
          .fonts(.bodyMediumRegular)
          .foregroundStyle(Asset.Colors.neutral.color)
          .multilineTextAlignment(.leading)
          .lineLimit(isExpanded ? nil : 1)
          .fixedSize(horizontal: false, vertical: true)
          .frame(maxWidth: .infinity, alignment: .leading)

        Asset.Images.arrowDownNoShaft.image
          .resizable()
          .frame(width: 16, height: 16)
          .rotationEffect(.degrees(isExpanded ? 180 : 0))
          .padding(.top, 3)
      }

      // 정보 구분은 기호 없이 글자 굵기와 간격으로 한다.
      HStack(spacing: 8) {
        Text(authorName)
          .fonts(.bodyMiniMedium)
          .foregroundStyle(Asset.Colors.neutral.color)

        if let createdAt = notice.createdAt {
          Text(CrewFormat.relativeTime(createdAt))
            .fonts(.bodyMiniRegular)
            .foregroundStyle(Asset.Colors.neutralSubtler.color)
        }
      }
    }
    .frame(maxWidth: .infinity, alignment: .leading)
    .padding(.vertical, 20)
    .contentShape(Rectangle())
  }

  // MARK: - private method

  /// 자동 공지(임장일, 모임 장소, 준비사항 변경)는 작성자 대신 '자동 공지' 로 보여준다.
  private var authorName: String {
    switch notice.authorType {
    case .system:
      L10n.crewNoticeAuto
    case .leader:
      notice.authorName ?? L10n.crewDetailLeader
    }
  }
}
