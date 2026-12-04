//
//  CrewCommentStatusType.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

public enum CrewCommentStatusType: String, Sendable, CaseIterable {
  case active = "ACTIVE"
  case deleted = "DELETED"
  /// 신고 처리로 가려짐
  case hidden = "HIDDEN"
}
