//
//  CrewScheduleDTO.swift
//  Infrastructure
//
//  Created by 최수훈 on 10/18/26.
//

import Foundation

import Domain

/// startTime, endTime 은 서버가 객체(LocalTime)로 내려 형태가 고정돼 있지 않다. 받지 않고 meetingStartAt, meetingEndAt 을 쓴다.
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
  let pendingParticipants: Int?
  let requiredParticipants: Int?
  let remainingSeats: Int?
  let cost: Int?
  let recruitStartAt: String?
  let recruitEndAt: String?
  let analysisTopics: [String]?
  let targetNote: String?
  let propertyIds: [Int]?
  let propertyCount: Int?
  let properties: [CrewPropertyDTO]?
  let leader: CrewLeaderSummaryDTO?
  let leaderIntro: String?
  let introTemplateId: Int?
  let meetingPlace: String?
  let meetingPlaceAddress: String?
  let meetingPlaceLat: Double?
  let meetingPlaceLng: Double?
  let operationNotice: String?
  let latestNotice: CrewScheduleNoticeDTO?
  let viewer: CrewScheduleViewerDTO?
  let publishedAt: String?
  let closedAt: String?
  let completedAt: String?
  let cancelledAt: String?
  let cancelReason: String?
  let cancelledBy: String?
  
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
      pendingParticipants: pendingParticipants ?? 0,
      // 스펙 정책: 성사 최소 인원 = ⌈정원 × 0.5⌉
      requiredParticipants: requiredParticipants ?? (maxParticipants + 1) / 2,
      remainingSeats: remainingSeats,
      cost: cost ?? 0,
      recruitStartAt: CrewDateFormat.parseDateTime(recruitStartAt),
      recruitEndAt: CrewDateFormat.parseDateTime(recruitEndAt),
      analysisTopics: (analysisTopics ?? []).compactMap(CrewAnalysisTopicType.init(rawValue:)),
      targetNote: targetNote?.nilIfEmpty,
      propertyIds: propertyIds ?? [],
      propertyCount: propertyCount,
      properties: (properties ?? []).compactMap { $0.toCrewProperty() }.sorted { $0.visitOrder < $1.visitOrder },
      leader: leader?.toCrewLeaderSummary(),
      leaderIntro: leaderIntro?.nilIfEmpty,
      introTemplateId: introTemplateId,
      meetingPlace: meetingPlace?.nilIfEmpty,
      meetingPlaceAddress: meetingPlaceAddress?.nilIfEmpty,
      meetingPlaceLatitude: meetingPlaceLat,
      meetingPlaceLongitude: meetingPlaceLng,
      operationNotice: operationNotice?.nilIfEmpty,
      latestNotice: latestNotice?.toCrewScheduleNotice(),
      viewer: viewer?.toCrewScheduleViewer(),
      publishedAt: CrewDateFormat.parseDateTime(publishedAt),
      closedAt: CrewDateFormat.parseDateTime(closedAt),
      completedAt: CrewDateFormat.parseDateTime(completedAt),
      cancelledAt: CrewDateFormat.parseDateTime(cancelledAt),
      cancelReason: cancelReason?.nilIfEmpty,
      cancelledBy: cancelledBy.flatMap(CrewCancelledByType.init(rawValue:))
    )
  }
}
