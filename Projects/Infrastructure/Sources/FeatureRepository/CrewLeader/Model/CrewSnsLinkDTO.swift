//
//  CrewSnsLinkDTO.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// SNS 링크. 지금 서버는 {name, url} 을 주지만 예전에 저장된 값은 주소 문자열만 올 수 있어 둘 다 받는다.
struct CrewSnsLinkDTO: Decodable {
  let name: String
  let url: String

  private enum CodingKeys: String, CodingKey {
    case name
    case url
  }

  init(from decoder: Decoder) throws {
    if let container = try? decoder.container(keyedBy: CodingKeys.self) {
      name = (try? container.decodeIfPresent(String.self, forKey: .name)) ?? ""
      url = (try? container.decodeIfPresent(String.self, forKey: .url)) ?? ""
    } else {
      name = ""
      url = (try? decoder.singleValueContainer().decode(String.self)) ?? ""
    }
  }
}
