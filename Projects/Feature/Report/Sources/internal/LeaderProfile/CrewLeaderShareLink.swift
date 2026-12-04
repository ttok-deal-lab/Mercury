//
//  CrewLeaderShareLink.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 크루장 프로필 공유 주소. 크루 상세 공유와 같은 웹 호스트의 /crew-leaders/{id}
enum CrewLeaderShareLink {
  static func url(leaderUserID: Int) -> URL? {
    #if DEBUG
    URL(string: "https://ttok-front-dev.estateslug.com/crew-leaders/\(leaderUserID)")
    #else
    URL(string: "https://estateslug.com/crew-leaders/\(leaderUserID)")
    #endif
  }
}
