//
//  CrewHTTPErrorMapper.swift
//  Infrastructure
//
//  Created by 최수훈 on 10/18/26.
//

import Foundation

import AppFoundation

/// 임장크루 API 의 HTTP 상태 코드를 화면에서 구분할 수 있는 MercuryError 로 바꾼다.
enum CrewHTTPErrorMapper {
  static func map(_ error: Error, conflict: MercuryErrorDefine) -> Error {
    guard let statusError = error as? HTTPStatusError else { return error }
    switch statusError.statusCode {
    case 409: return MercuryError(conflict)
    case 413: return MercuryError(.crewFileTooLarge)
    case 400: return MercuryError(.crewInvalidRequest)
    default: return error
    }
  }
}
