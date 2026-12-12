//
//  CrewSnsLink.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 크루장 SNS 링크. 프로필에는 크루장이 정한 이름의 버튼으로 보인다.
public struct CrewSnsLink: Sendable, Equatable, Hashable {
  /// 버튼 이름 (1~10자)
  public let name: String
  /// http 또는 https 주소
  public let url: String

  public init(name: String, url: String) {
    self.name = name
    self.url = url
  }
}
