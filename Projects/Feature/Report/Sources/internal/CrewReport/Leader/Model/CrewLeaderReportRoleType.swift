//
//  CrewLeaderReportRoleType.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 크루장 보고서를 보는 사람의 처지. 화면 아래쪽(가격, 판매 현황, 파일)이 이에 따라 바뀐다.
enum CrewLeaderReportRoleType: Equatable {
  /// 크루원 할인가로 살 수 있다 (C7)
  case memberPrice
  /// 정가로 살 수 있다 (C7-1)
  case listPrice
  /// 올린 크루장: 판매 현황 (C7-2)
  case uploader
  /// 이미 샀다 (C8)
  case purchased

  init(report: CrewLeaderReport, myUserID: Int?) {
    // 판매 현황은 올린 크루장에게만 온다. 응답이 비어 와도 내 보고서면 판매 현황 화면을 보여준다.
    if report.sales != nil || (myUserID != nil && report.crewLeaderUserId == myUserID) {
      self = .uploader
    } else if report.isPurchased {
      self = .purchased
    } else if report.isMemberPriceApplied {
      self = .memberPrice
    } else {
      self = .listPrice
    }
  }

  /// 구매 버튼이 있는 처지
  var canPurchase: Bool {
    self == .memberPrice || self == .listPrice
  }
}
