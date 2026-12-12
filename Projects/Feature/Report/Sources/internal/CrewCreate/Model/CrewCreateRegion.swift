//
//  CrewCreateRegion.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 크루 지역. 서버에는 시·도, 시·군·구, 읍·면·동으로 나눠 보낸다.
struct CrewCreateRegion: Equatable {
  let province: String
  let city: String
  /// 지역 시트로 고르면 읍·면·동이 없다 (빈 글자)
  let district: String

  /// 예) 서울 관악구 봉천동
  var displayName: String {
    [CrewFormat.shortProvinceName(province), city, district]
      .filter { !$0.isEmpty }
      .joined(separator: " ")
  }
}
