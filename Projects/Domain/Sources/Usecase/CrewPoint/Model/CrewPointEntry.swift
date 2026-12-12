//
//  CrewPointEntry.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 포인트 내역 한 줄
public struct CrewPointEntry: Sendable, Identifiable, Equatable {
  public let id: Int
  public let type: CrewPointEntryType?
  /// 늘 양수. 더하고 빼는 방향은 type 으로 본다.
  public let amount: Int
  public let title: String
  /// 관련 크루 제목
  public let relatedScheduleTitle: String?
  public let createdAt: Date?
  /// 소멸 시각 (적립, 돌려받음만)
  public let expiresAt: Date?

  public init(
    id: Int,
    type: CrewPointEntryType?,
    amount: Int,
    title: String,
    relatedScheduleTitle: String?,
    createdAt: Date?,
    expiresAt: Date?
  ) {
    self.id = id
    self.type = type
    self.amount = amount
    self.title = title
    self.relatedScheduleTitle = relatedScheduleTitle
    self.createdAt = createdAt
    self.expiresAt = expiresAt
  }
}
