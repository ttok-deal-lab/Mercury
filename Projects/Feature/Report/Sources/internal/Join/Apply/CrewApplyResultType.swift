//
//  CrewApplyResultType.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 참가 신청 결과
enum CrewApplyResultType {
  /// 유료 크루는 결제 대기 신청, 무료 크루는 확정된 신청이 온다.
  case applied(CrewMatchApplication)
  /// 안내 팝업을 보여준 뒤 상세를 새로고침한다.
  case rejected(CrewApplyRejectionType)
}
