//
//  CrewDetailImagePagerView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import UIComponent

/// 상세 맨 위 이미지. 크루에는 따로 올리는 사진이 없어 대상 물건 사진을 방문 순서대로 넘겨 본다.
/// 사진이 없는 물건도 한 장으로 세어 'n / 전체' 가 물건 수와 맞게 한다.
struct CrewDetailImagePagerView: View {

  /// 대상 물건마다 사진 주소 하나. 사진이 없는 물건은 nil
  let imageURLs: [URL?]
  @State private var currentIndex = 0

  var body: some View {
    Group {
      if imageURLs.isEmpty {
        placeholder()
      } else {
        TabView(selection: $currentIndex) {
          ForEach(Array(imageURLs.enumerated()), id: \.offset) { index, url in
            page(url)
              .tag(index)
          }
        }
        .tabViewStyle(.page(indexDisplayMode: .never))
      }
    }
    .frame(maxWidth: .infinity)
    .aspectRatio(375.0 / 216.0, contentMode: .fit)
    .clipped()
    .overlay(alignment: .bottomTrailing) {
      if imageURLs.count > 1 {
        Text("\(currentIndex + 1) / \(imageURLs.count)")
          .fonts(.captionLargeMedium)
          .foregroundStyle(Asset.Colors.neutralWhite.color)
          .monospacedDigit()
          .padding(.horizontal, 10)
          .frame(height: 24)
          .background(Asset.Colors.neutral.color.opacity(0.6))
          .clipShape(Capsule())
          .padding(.trailing, 16)
          .padding(.bottom, 12)
      }
    }
  }

  // MARK: - private method

  @ViewBuilder
  private func page(_ url: URL?) -> some View {
    if let url {
      CachedAsyncImage(url: url) { image in
        image
          .resizable()
          .scaledToFill()
      } placeholder: {
        placeholder()
      }
    } else {
      placeholder()
    }
  }

  private func placeholder() -> some View {
    Asset.Colors.neutralWeak.color
      .overlay {
        Asset.Images.gallery.image
          .renderingMode(.template)
          .resizable()
          .scaledToFit()
          .frame(width: 24, height: 24)
          .foregroundStyle(Asset.Colors.neutralMuted.color)
      }
  }
}
