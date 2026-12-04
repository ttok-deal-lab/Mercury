//
//  CrewNoticeRowView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import UIComponent

/// 공지 한 건: 내용, 그 아래 작성자('자동 공지' 또는 크루장 이름)와 지난 시각
struct CrewNoticeRowView: View {

  let notice: CrewScheduleNotice

  var body: some View {
    VStack(alignment: .leading, spacing: 6) {
      Text(notice.content)
        .fonts(.bodyMediumRegular)
        .foregroundStyle(Asset.Colors.neutral.color)
        .multilineTextAlignment(.leading)
        .fixedSize(horizontal: false, vertical: true)

      // 정보 구분은 기호 없이 글자 굵기와 간격으로 한다.
      HStack(spacing: 8) {
        Text(authorName)
          .fonts(.bodyMiniMedium)
          .foregroundStyle(Asset.Colors.neutralSubtler.color)

        if let createdAt = notice.createdAt {
          Text(CrewFormat.relativeTime(createdAt))
            .fonts(.bodyMiniRegular)
            .foregroundStyle(Asset.Colors.neutralSubtle.color)
        }
      }
    }
    .frame(maxWidth: .infinity, alignment: .leading)
    .padding(.vertical, 20)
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
