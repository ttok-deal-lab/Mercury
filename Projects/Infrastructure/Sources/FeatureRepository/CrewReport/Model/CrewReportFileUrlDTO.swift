//
//  CrewReportFileUrlDTO.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

struct CrewReportFileUrlDTO: Decodable {
  let url: String?
  let expiresAt: String?
  let pageCount: Int?

  func toCrewReportFileURL() -> CrewReportFileURL? {
    guard let url = url.flatMap(URL.init(string:)) else { return nil }
    return CrewReportFileURL(url: url, expiresAt: CrewDateFormat.parseDateTime(expiresAt), pageCount: pageCount)
  }
}
