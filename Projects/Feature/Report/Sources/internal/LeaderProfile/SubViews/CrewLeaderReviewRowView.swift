//
//  CrewLeaderReviewRowView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import UIComponent

/// 받은 리뷰 한 개 (B2-2): 별점, 내용, 작성자와 날짜, 크루장 답글
struct CrewLeaderReviewRowView: View {

  let review: CrewReview
  let leaderName: String
  /// 내 프로필이고 아직 답글이 없을 때
  let showsReplyAction: Bool
  let onReply: () -> Void

  var body: some View {
    VStack(alignment: .leading, spacing: .zero) {
      HStack(spacing: 8) {
        CrewStarRatingView(rating: review.rating, starSize: 13, spacing: 5)

        Text(String(format: "%.1f", review.rating))
          .fonts(.bodyMicroBold)
          .foregroundStyle(Asset.Colors.neutral.color)
      }

      Text(review.content)
        .fonts(.bodyMediumMedium)
        .foregroundStyle(Asset.Colors.neutral.color)
        .frame(maxWidth: .infinity, alignment: .leading)
        .fixedSize(horizontal: false, vertical: true)
        .padding(.top, 10)

      HStack(spacing: 8) {
        if let nickname = review.nickname {
          Text(nickname)
            .foregroundStyle(Asset.Colors.neutral.color)
        }
        if let createdAt = review.createdAt {
          Text(CrewFormat.monthDay(createdAt))
            .foregroundStyle(Asset.Colors.neutralSubtler.color)
        }
      }
      .fonts(.bodyMiniMedium)
      .lineLimit(1)
      .padding(.top, 8)

      if showsReplyAction {
        Button(action: onReply) {
          Text(L10n.crewCommentReply)
            .fonts(.bodyMiniMedium)
            .foregroundStyle(Asset.Colors.primary.color)
            .padding(.vertical, 4)
            .contentShape(Rectangle())
        }
        .padding(.top, 7)
      }

      if let reply = review.leaderReply?.trimmedOrNil {
        CrewReplyBoxView(name: leaderName, authorType: .crewLeader, content: reply)
          .padding(.top, 13)
      }
    }
  }
}
