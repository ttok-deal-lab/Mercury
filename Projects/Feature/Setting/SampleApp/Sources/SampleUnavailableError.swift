//
//  SampleUnavailableError.swift
//  SettingSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 샘플앱에서 이 화면들이 쓰지 않는 API. 부르면 어디서 불렀는지 남긴다.
struct SampleUnavailableError: Error, CustomStringConvertible {
  let function: String

  var description: String {
    "샘플앱에 없는 API: \(function)"
  }
}
