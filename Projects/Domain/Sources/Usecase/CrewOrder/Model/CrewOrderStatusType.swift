//
//  CrewOrderStatusType.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

public enum CrewOrderStatusType: String, Sendable, CaseIterable {
  case ready = "READY"
  case pending = "PENDING"
  case paid = "PAID"
  case cancelled = "CANCELLED"
  case refunded = "REFUNDED"
  case partialRefunded = "PARTIAL_REFUNDED"
  case failed = "FAILED"
}
