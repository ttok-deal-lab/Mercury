//
//  CrewBlockConfirmType.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import UIComponent

/// 차단 확인 팝업 문구 (B1-5). 누가 누구를 차단하느냐에 따라 숨겨지는 범위가 달라 안내가 셋이다.
enum CrewBlockConfirmType {
  /// 크루장이 아닌 사용자를 차단
  case user
  /// 크루장을 차단: 그 크루장의 모집 글도 숨겨진다.
  case leader
  /// 크루장이 자기 크루의 사용자를 차단: 상대가 참가 신청, 댓글을 못 한다.
  case byLeader

  var message: String {
    let body: String
    switch self {
    case .user:
      body = L10n.crewBlockConfirmUser
    case .leader:
      // 시트 값에는 쉼표를 넣을 수 없어 쉼표 자리에서 나눈 문구를 잇는다.
      body = "\(L10n.crewBlockConfirmLeaderPost),\n\(L10n.crewBlockConfirmLeaderComment), \(L10n.crewBlockConfirmLeaderReview)\n\(L10n.crewBlockConfirmLeaderJoined)"
    case .byLeader:
      body = L10n.crewBlockConfirmByLeader
    }
    return "\(body)\n\(L10n.crewBlockConfirmGuide)"
  }
}
