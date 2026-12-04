//
//  CrewScheduleOpenAlarmDTO.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/4/26.
//

import Foundation

import Domain

struct CrewScheduleOpenAlarmDTO: Decodable {
  let crewScheduleId: Int?
  let openAlarmed: Bool?
}
