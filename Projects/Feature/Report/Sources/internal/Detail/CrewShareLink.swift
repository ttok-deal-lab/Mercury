//
//  CrewShareLink.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 크루 공유 주소. 서버가 알림에 싣는 경로(/crews/{id})와 같게 맞춘다.
enum CrewShareLink {
  static func url(scheduleID: Int) -> URL? {
    #if DEBUG
    URL(string: "https://ttok-front-dev.estateslug.com/crews/\(scheduleID)")
    #else
    URL(string: "https://estateslug.com/crews/\(scheduleID)")
    #endif
  }
}
