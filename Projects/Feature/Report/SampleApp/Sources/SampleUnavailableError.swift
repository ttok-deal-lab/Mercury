//
//  SampleUnavailableError.swift
//  ReportSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 아직 샘플 데이터를 만들지 않은 기능. 화면을 만드는 story 에서 샘플 응답으로 바꾼다.
struct SampleUnavailableError: LocalizedError {
  let function: String

  var errorDescription: String? {
    "샘플 데이터 없음: \(function)"
  }
}
