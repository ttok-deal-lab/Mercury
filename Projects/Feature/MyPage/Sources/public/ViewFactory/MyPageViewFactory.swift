//
//  MyPageViewFactory.swift
//  MyPage
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import Router

/// 설정 탭에서 여는 화면 (닉네임 변경 등)
public struct MyPageViewFactory: ViewFactory {

  private let mypageUsecase: MyPageUsecasable

  public init(mypageUsecase: MyPageUsecasable) {
    self.mypageUsecase = mypageUsecase
  }

  public func makeView(_ myPageRoute: MyPageRoute) -> some View {
    switch myPageRoute.route {
    case .nicknameEdit(let nickname):
      NicknameEditView(nickname: nickname, mypageUsecase: mypageUsecase)
    }
  }
}
