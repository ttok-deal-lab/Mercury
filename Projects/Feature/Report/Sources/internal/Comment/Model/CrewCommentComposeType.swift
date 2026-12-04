//
//  CrewCommentComposeType.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 화면 아래 입력 줄이 하는 일. 새 댓글은 위 입력 칸에서 쓴다.
enum CrewCommentComposeType: Equatable {
  /// 크루장이 일반 댓글에 답글 (E6-7)
  case reply(parent: CrewComment)
  /// 내 댓글 수정
  case edit(comment: CrewComment)
}
