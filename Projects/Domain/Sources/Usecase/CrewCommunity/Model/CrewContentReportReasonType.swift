//
//  CrewContentReportReasonType.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 신고 사유
public enum CrewContentReportReasonType: String, Sendable, CaseIterable {
  /// 스팸/광고
  case spam = "SPAM"
  /// 욕설/비하
  case abuse = "ABUSE"
  /// 개인정보 노출
  case privacy = "PRIVACY"
  /// 음란/불법 정보
  case illegal = "ILLEGAL"
  /// 기타. 내용(1~200자)을 함께 보낸다.
  case etc = "ETC"
}
