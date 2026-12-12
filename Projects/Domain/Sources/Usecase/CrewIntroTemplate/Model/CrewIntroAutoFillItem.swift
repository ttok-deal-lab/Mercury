//
//  CrewIntroAutoFillItem.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 소개 본문에 넣는 자동 입력 항목과 지금 값. 편집 중 미리보기를 앱에서 바꿀 때 쓴다.
public struct CrewIntroAutoFillItem: Sendable, Equatable, Hashable {
  /// 본문에 넣는 글. 예) {활동 지역}
  public let token: String
  /// 칩 이름. 예) 활동 지역
  public let label: String
  /// 지금 값. 없으면 빈 글
  public let value: String

  public init(token: String, label: String, value: String) {
    self.token = token
    self.label = label
    self.value = value
  }
}
