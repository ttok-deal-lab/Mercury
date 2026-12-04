//
//  CrewSignedInUser.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain

/// 로그인한 사용자. 내 댓글, 내 프로필처럼 '나' 를 가려야 하는 화면이 쓴다.
/// 서버 응답에 '내 것' 표시가 없어 작성자 ID 를 로그인 정보와 비교한다.
enum CrewSignedInUser {
  /// 로그인하지 않았으면 nil
  static var id: Int? {
    MercuryContainer.shared.resolve(SignInInformationReadable.self).userInfo?.id
  }
}
