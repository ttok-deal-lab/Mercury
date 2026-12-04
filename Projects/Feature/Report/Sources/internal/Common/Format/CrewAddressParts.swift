//
//  CrewAddressParts.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 주소 앞부분을 시·도, 시·군·구, 읍·면·동으로 나눈다.
/// 예) "서울특별시 관악구 봉천동 123-4" → 서울특별시 / 관악구 / 봉천동, "경기도 성남시 분당구 정자동" → 경기도 / 성남시 분당구 / 정자동
struct CrewAddressParts: Equatable {
  let province: String?
  let city: String?
  /// 도로명 주소처럼 읍·면·동이 없으면 nil
  let district: String?

  init(_ address: String) {
    let tokens = address.split(separator: " ").map(String.init)
    province = tokens.first
    guard tokens.count > 1 else {
      city = nil
      district = nil
      return
    }
    var cityTokens = [tokens[1]]
    var districtIndex = 2
    // 일반구가 있는 시는 '시 + 구' 를 시·군·구로 본다.
    if tokens.count > 2, tokens[1].hasSuffix("시"), tokens[2].hasSuffix("구") {
      cityTokens.append(tokens[2])
      districtIndex = 3
    }
    city = cityTokens.joined(separator: " ")
    if tokens.count > districtIndex, Self.isDistrict(tokens[districtIndex]) {
      district = tokens[districtIndex]
    } else {
      district = nil
    }
  }

  /// 시·도 약칭과 시·군·구, 읍·면·동. 예) 서울 관악구 봉천동
  var shortText: String {
    [province.map(CrewFormat.shortProvinceName), city, district]
      .compactMap { $0 }
      .joined(separator: " ")
  }

  /// 시·도 약칭과 시·군·구. 예) 서울 관악구
  var shortRegionText: String? {
    guard let province, let city else { return nil }
    return "\(CrewFormat.shortProvinceName(province)) \(city)"
  }

  // MARK: - private method

  /// 읍·면·동·리·가로 끝나는 행정구역 (도로명의 '…로', '…길' 은 아니다)
  private static func isDistrict(_ token: String) -> Bool {
    ["동", "읍", "면", "리", "가"].contains { token.hasSuffix($0) }
  }
}
