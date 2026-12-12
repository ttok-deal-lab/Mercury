//
//  CrewContentReportTarget.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 신고 시트(B1-4)에 띄울 대상. 시트 위에 작성자와 글 첫 줄을 보여준다.
struct CrewContentReportTarget: Identifiable, Equatable {
  let type: CrewContentReportTargetType
  let targetID: Int
  let authorName: String
  let content: String

  var id: String { "\(type.rawValue)-\(targetID)" }

  init(type: CrewContentReportTargetType, targetID: Int, authorName: String, content: String) {
    self.type = type
    self.targetID = targetID
    self.authorName = authorName
    self.content = content
  }

  init(comment: CrewComment) {
    self.init(type: .crewComment, targetID: comment.id, authorName: comment.nickname, content: comment.content)
  }
}
