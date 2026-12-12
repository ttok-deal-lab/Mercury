//
//  CrewServerError.swift
//  Domain
//
//  Created by 최수훈 on 12/4/26.
//

import Foundation

/// 임장크루 API 가 실패 응답으로 알려 준 오류.
/// errorCode 가 없는 응답은 code 가 unknown 이라 statusCode 로 구분한다.
public struct CrewServerError: Error, Sendable, Equatable {
  public let code: CrewServerErrorCodeType
  /// HTTP 상태 코드
  public let statusCode: Int
  /// 서버가 보낸 설명. 화면 문구로 쓰지 않고 로그에만 남긴다.
  public let message: String?
  /// 진행 중 크루 때문에 막힌 경우(crewInProgress)의 역할과 건수
  public let inProgress: CrewInProgressDetail?

  public init(
    code: CrewServerErrorCodeType,
    statusCode: Int,
    message: String? = nil,
    inProgress: CrewInProgressDetail? = nil
  ) {
    self.code = code
    self.statusCode = statusCode
    self.message = message
    self.inProgress = inProgress
  }
}
