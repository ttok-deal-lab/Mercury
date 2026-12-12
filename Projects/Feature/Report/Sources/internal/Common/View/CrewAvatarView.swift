//
//  CrewAvatarView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import UIComponent

/// 둥근 프로필 사진. 사진이 없으면 회색 원에 흰 사람 모양을 보여준다 (답글 32, 크루장 프로필 64).
struct CrewAvatarView: View {

  var url: URL?
  let size: CGFloat

  var body: some View {
    CachedAsyncImage(url: url) { image in
      image
        .resizable()
        .scaledToFill()
    } placeholder: {
      Asset.Images.person.image
        .renderingMode(.template)
        .resizable()
        .scaledToFit()
        .foregroundStyle(Asset.Colors.neutralWhite.color)
        .padding(size * 0.22)
        .background(Asset.Colors.neutralMuted.color)
    }
    .frame(width: size, height: size)
    .clipShape(Circle())
  }
}
