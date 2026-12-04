//
//  CrewCommentViewerContext.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 댓글을 보는 사람 기준 정보. ⋯ 메뉴 항목, 답글 권한, 차단 확인 문구, 입력 가능 여부를 정한다.
struct CrewCommentViewerContext: Equatable {
  let myUserID: Int?
  let leaderUserID: Int?
  /// 이 크루의 크루장이 보고 있다.
  let isLeader: Bool
  /// 크루장이 나를 차단해 댓글을 쓸 수 없다.
  var isBlockedByLeader: Bool

  /// 크루 정보를 받기 전. 내 댓글만 가릴 수 있다.
  static var unknown: CrewCommentViewerContext {
    CrewCommentViewerContext(myUserID: CrewSignedInUser.id, leaderUserID: nil, isLeader: false, isBlockedByLeader: false)
  }

  init(myUserID: Int?, leaderUserID: Int?, isLeader: Bool, isBlockedByLeader: Bool) {
    self.myUserID = myUserID
    self.leaderUserID = leaderUserID
    self.isLeader = isLeader
    self.isBlockedByLeader = isBlockedByLeader
  }

  init(schedule: CrewSchedule, myUserID: Int? = CrewSignedInUser.id) {
    self.init(
      myUserID: myUserID,
      leaderUserID: schedule.crewLeaderUserId,
      isLeader: schedule.viewer?.role == .leader,
      isBlockedByLeader: schedule.viewer?.isBlockedByLeader == true
    )
  }

  func isMine(_ comment: CrewComment) -> Bool {
    if let myUserID, comment.userId == myUserID {
      return true
    }
    // 크루장이 자기 크루에서 크루장 이름으로 쓴 댓글도 내 댓글이다.
    return isLeader && comment.userId == leaderUserID
  }

  /// 지운 댓글, 가려진 댓글에는 메뉴가 없다.
  func menuItems(for comment: CrewComment) -> [CrewCommentMenuItemType] {
    guard comment.status == .active else { return [] }
    return isMine(comment) ? [.edit, .delete] : [.report, .block]
  }

  /// 답글은 크루장만, 크루장이 아닌 사람의 일반 댓글에 한 단계로 단다.
  /// 이미 답글이 달린 댓글에는 '답글 달기' 를 다시 보여주지 않는다 (E6-7).
  func canReply(to comment: CrewComment) -> Bool {
    isLeader
      && !comment.isReply
      && comment.status == .active
      && comment.authorType != .crewLeader
      && comment.userId != leaderUserID
      && comment.replies.isEmpty
  }

  func blockConfirmType(target comment: CrewComment) -> CrewBlockConfirmType {
    if isLeader {
      return .byLeader
    }
    if comment.authorType == .crewLeader || comment.userId == leaderUserID {
      return .leader
    }
    return .user
  }
}
