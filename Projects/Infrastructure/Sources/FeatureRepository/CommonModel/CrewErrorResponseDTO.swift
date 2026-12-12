//
//  CrewErrorResponseDTO.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/4/26.
//

import Foundation

import Domain

/// 임장크루 API 오류 응답 본문 (ErrorResponse).
/// detail 은 errorCode 마다 모양이 달라질 수 있어, 필요한 값만 읽고 나머지는 실패해도 넘어간다.
struct CrewErrorResponseDTO: Decodable {
  let message: String?
  let errorCode: String?
  let inProgress: CrewInProgressDetail?

  private enum CodingKeys: String, CodingKey {
    case message
    case errorCode
    case detail
  }

  private enum DetailKeys: String, CodingKey {
    case role
    case count
  }

  init(from decoder: Decoder) throws {
    let container = try decoder.container(keyedBy: CodingKeys.self)
    message = try? container.decodeIfPresent(String.self, forKey: .message)
    errorCode = try? container.decodeIfPresent(String.self, forKey: .errorCode)

    let detail = try? container.nestedContainer(keyedBy: DetailKeys.self, forKey: .detail)
    let role = (try? detail?.decodeIfPresent(String.self, forKey: .role))
      .flatMap(CrewInProgressRoleType.init(rawValue:))
    let count = try? detail?.decodeIfPresent(Int.self, forKey: .count)
    if let role, let count {
      inProgress = CrewInProgressDetail(role: role, count: count)
    } else {
      inProgress = nil
    }
  }
}
