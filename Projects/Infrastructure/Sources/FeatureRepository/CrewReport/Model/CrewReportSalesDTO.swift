//
//  CrewReportSalesDTO.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

struct CrewReportSalesDTO: Decodable {
  let salesAmount: Int?
  let memberPriceCount: Int?
  let listPriceCount: Int?
  let expectedPayout: Int?

  func toCrewReportSales() -> CrewReportSales {
    CrewReportSales(
      salesAmount: salesAmount ?? 0,
      memberPriceCount: memberPriceCount ?? 0,
      listPriceCount: listPriceCount ?? 0,
      expectedPayout: expectedPayout ?? 0
    )
  }
}
