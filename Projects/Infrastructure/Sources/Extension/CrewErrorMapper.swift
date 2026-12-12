//
//  CrewErrorMapper.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/4/26.
//

import Foundation

import AppFoundation
import Domain

/// 임장크루 API 실패 응답(HTTPStatusError 본문의 ErrorResponse)을 Domain 오류로 바꾼다.
/// HTTP 실패가 아닌 오류(네트워크 끊김, 디코딩 실패 등)는 그대로 돌려준다.
enum CrewErrorMapper {
  static func map(_ error: Error) -> Error {
    guard let statusError = error as? HTTPStatusError else { return error }
    let response = statusError.body.flatMap {
      try? JSONDecoder().decode(CrewErrorResponseDTO.self, from: $0)
    }
    return CrewServerError(
      code: response?.errorCode.flatMap(CrewServerErrorCodeType.init(rawValue:)) ?? .unknown,
      statusCode: statusError.statusCode,
      message: response?.message,
      inProgress: response?.inProgress
    )
  }
}
