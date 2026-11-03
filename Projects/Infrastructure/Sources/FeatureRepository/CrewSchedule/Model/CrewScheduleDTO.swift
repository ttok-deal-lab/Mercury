//
//  CrewScheduleDTO.swift
//  Infrastructure
//
//  Created by 최수훈 on 10/18/26.
//

import Foundation

import Domain

/// startTime · endTime 은 서버 직렬화 형태가 확정되지 않아(LocalTime) 받지 않고 meetingStartAt · meetingEndAt 을 쓴다.
struct CrewScheduleDTO: Decodable {
  let crewScheduleId: Int?
  let crewLeaderUserId: Int?
  let title: String?
  let description: String?
  let status: String?
  let province: String?
  let city: String?
  let district: String?
  let meetingStartAt: String?
  let meetingEndAt: String?
  let maxParticipants: Int?
  let currentParticipants: Int?
  let requiredParticipants: Int?
  let cost: Int?
  let propertyIds: [Int]?
  let recruitEndAt: String?
  let meetingPlace: String?
  let operationNotice: String?
  
  func toCrewSchedule() -> CrewSchedule? {
    guard let crewScheduleId else { return nil }
    let maxParticipants = maxParticipants ?? 0
    return CrewSchedule(
      id: crewScheduleId,
      crewLeaderUserId: crewLeaderUserId ?? 0,
      title: title ?? "",
      description: description,
      status: status.flatMap(CrewScheduleStatusType.init(rawValue:)),
      province: province ?? "",
      city: city ?? "",
      district: district ?? "",
      meetingStartAt: CrewDateFormat.parseDateTime(meetingStartAt),
      meetingEndAt: CrewDateFormat.parseDateTime(meetingEndAt),
      maxParticipants: maxParticipants,
      currentParticipants: currentParticipants ?? 0,
      // 스펙 정책: 성사 최소 인원 = ⌈정원 × 0.5⌉
      requiredParticipants: requiredParticipants ?? (maxParticipants + 1) / 2,
      cost: cost ?? 0,
      propertyIds: propertyIds ?? [],
      recruitEndAt: CrewDateFormat.parseDateTime(recruitEndAt),
      meetingPlace: meetingPlace,
      operationNotice: operationNotice
    )
  }
}
