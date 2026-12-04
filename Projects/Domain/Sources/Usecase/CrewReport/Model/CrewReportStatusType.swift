//
//  CrewReportStatusType.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

public enum CrewReportStatusType: String, Sendable, CaseIterable {
  case uploaded = "UPLOADED"
  case approved = "APPROVED"
  case rejected = "REJECTED"
  case deleted = "DELETED"
}
