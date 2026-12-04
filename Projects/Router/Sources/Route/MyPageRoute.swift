//
//  MyPageRoute.swift
//  Router
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 설정 탭(마이페이지)에서 여는 화면
public struct MyPageRoute: Hashable {
  public private(set) var route: Route

  public init(route: Route) {
    self.route = route
  }

  public enum Route: Hashable {
    /// 닉네임 변경 (D0-1). 지금 닉네임을 입력 칸에 채워 연다.
    case nicknameEdit(nickname: String)
  }

  public func hash(into hasher: inout Hasher) {
    hasher.combine(route)
  }
}
