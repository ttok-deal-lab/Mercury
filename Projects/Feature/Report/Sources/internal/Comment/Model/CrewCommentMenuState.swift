//
//  CrewCommentMenuState.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 열려 있는 ⋯ 메뉴. 위치는 그 댓글의 ⋯ 버튼이 anchor preference 로 알려준다.
struct CrewCommentMenuState: Equatable {
  let comment: CrewComment
  let items: [CrewCommentMenuItemType]
}
