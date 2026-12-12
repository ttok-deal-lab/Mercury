//
//  CrewReportPurchaseStatusType.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

public enum CrewReportPurchaseStatusType: String, Sendable, CaseIterable {
  case pending = "PENDING"
  case paid = "PAID"
  case refunded = "REFUNDED"
}
