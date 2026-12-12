//
//  CrewViewerMatchDTO.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/4/26.
//

import Foundation

import Domain

struct CrewViewerMatchDTO: Decodable {
  let matchId: Int?
  let status: String?
  let participantCount: Int?
  let paymentDueAt: String?
  let cancelReasonCode: String?
  
  func toCrewViewerMatch() -> CrewViewerMatch? {
    guard let matchId else { return nil }
    return CrewViewerMatch(
      matchId: matchId,
      status: status.flatMap(CrewMatchStatusType.init(rawValue:)),
      participantCount: participantCount ?? 1,
      paymentDueAt: CrewDateFormat.parseDateTime(paymentDueAt),
      cancelReasonCode: cancelReasonCode.flatMap(CrewMatchCancelReasonCodeType.init(rawValue:))
    )
  }
}
