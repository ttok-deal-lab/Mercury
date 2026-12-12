//
//  SampleSignInInformation.swift
//  ReportSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain

/// 샘플앱의 로그인 사용자. 내 댓글, 내 프로필을 가르는 화면이 이 ID 를 쓴다.
struct SampleSignInInformation: SignInInformationReadable {
  /// 샘플 댓글, 리뷰의 '나'
  static let myUserID = 1
  static let myNickname = "임장초보"

  var accessToken: UserAccessToken? {
    UserAccessToken(value: "sample")
  }

  var userInfo: UserInformation? {
    UserInformation(id: Self.myUserID, email: "sample@example.com", name: Self.myNickname, status: .active)
  }

  /// 화면이 로그인 정보를 찾을 수 있게 앱과 같은 자리에 등록한다.
  static func register() {
    MercuryContainer.shared.register(SignInInformationReadable.self, instance: SampleSignInInformation())
  }
}
