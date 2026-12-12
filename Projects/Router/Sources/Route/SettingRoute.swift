//
//  SettingRoute.swift
//  Router
//
//  Created by 최수훈 on 11/1/25.
//

import Foundation

public struct SettingRoute: Hashable {
  public private(set) var route: Route
  
  public init(route: Route) {
    self.route = route
  }
  
  public enum Route: Hashable {
    case settingList
    case version
    case signOut
    case license
    /// 차단한 사용자 (B1-7)
    case blockedUsers
  }
  
  public func hash(into hasher: inout Hasher) {
    hasher.combine(route)
  }
}
