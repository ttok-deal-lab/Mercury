//
//  CrewCommentAuthorType.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 댓글 작성자가 그 크루에서 어떤 사람인지. 이름 옆 라벨(크루장, 크루원)에 쓴다.
public enum CrewCommentAuthorType: String, Sendable, CaseIterable {
  case generalUser = "GENERAL_USER"
  case crewLeader = "CREW_LEADER"
  case crewMember = "CREW_MEMBER"
  /// 서버가 구분하지 못한 경우
  case error = "ERROR"
}
