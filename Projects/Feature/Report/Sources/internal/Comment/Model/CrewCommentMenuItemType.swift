//
//  CrewCommentMenuItemType.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import UIComponent

/// 댓글 ⋯ 메뉴 항목. 남의 댓글은 신고, 차단, 내 댓글은 수정, 삭제.
enum CrewCommentMenuItemType: Hashable, CaseIterable {
  case report
  case block
  case edit
  case delete

  var title: String {
    switch self {
    case .report: L10n.crewCommentReport
    case .block: L10n.crewCommentBlock
    case .edit: L10n.crewCommentEdit
    case .delete: L10n.crewCommentDelete
    }
  }
}
