//
//  CrewReviewVisibilityType.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

public enum CrewReviewVisibilityType: String, Sendable, CaseIterable {
  /// 공개
  case `public` = "PUBLIC"
  /// 나만 보기
  case `private` = "PRIVATE"
  /// 신고 처리로 숨겨짐. 수정할 수 없고 작성자가 고를 수 없는 값이다.
  case blocked = "BLOCKED"
}
