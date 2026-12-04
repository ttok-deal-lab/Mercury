//
//  UserProfileView.swift
//  MyPage
//
//  Created by 최수훈 on 10/28/25.
//

import SwiftUI

import Domain
import UIComponent

/// 설정 탭 위쪽 프로필: 닉네임(연필 → 닉네임 변경), 이메일, 로그인 방식
struct UserProfileView: View {
  let profile: UserProfileInfo?
  let onTapEditNickname: () -> Void

  var body: some View {
    VStack(alignment: .leading, spacing: 0) {
      HStack(spacing: 0) {
        Text(profile?.displayName ?? "")
          .fonts(.titleLargeBold)
          .foregroundStyle(Asset.Colors.neutral.color)
          .lineLimit(1)

        Button(action: onTapEditNickname) {
          Asset.Images.edit1.image
            .resizable()
            .renderingMode(.template)
            .foregroundStyle(Asset.Colors.neutralSubtle.color)
            .frame(width: 16, height: 16)
            // 아이콘이 작아 누르기 쉽게 터치 영역을 넓힌다.
            .padding(10)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .padding(.leading, 2)
        .disabled(profile == nil)

        Spacer(minLength: 0)
      }
      .frame(height: 26)

      Text(profile?.email ?? "")
        .fonts(.bodyMiniRegular)
        .foregroundStyle(Asset.Colors.neutralSubtler.color)
        .padding(.top, 9)

      if let provider = profile?.provider {
        HStack(spacing: 6) {
          provider.logoImage
            .resizable()
            .aspectRatio(contentMode: .fit)
            .frame(width: 12, height: 12)
          Text(provider.loginText)
            .fonts(.bodyMiniRegular)
            .foregroundStyle(Asset.Colors.neutralSubtler.color)
        }
        .padding(.top, 8)
      }
    }
    .padding(.top, 15)
    .padding(.bottom, 20)
    .padding(.horizontal, 20)
    .frame(maxWidth: .infinity, alignment: .leading)
    .background(.white)
  }
}

extension OauthProvider {
  /// 예) 카카오로 로그인
  var loginText: String {
    switch self {
    case .google: L10n.mypageLoginGoogle
    case .apple: L10n.mypageLoginApple
    case .kakao: L10n.mypageLoginKakao
    case .naver: L10n.mypageLoginNaver
    }
  }

  var logoImage: Image {
    switch self {
    case .google: Asset.Images.googleLogo.image
    case .apple: Asset.Images.appleLogo.image
    case .kakao: Asset.Images.kakaoLogo.image
    case .naver: Asset.Images.naverLogo.image
    }
  }
}
