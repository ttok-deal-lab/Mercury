//
//  CrewSearchRecentView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import UIComponent

/// 최근 검색어 (A7). 누르면 그 검색어로 찾고, × 로 하나씩 또는 전체삭제로 모두 지운다.
struct CrewSearchRecentView: View {

  let keywords: [String]
  let onSelect: (String) -> Void
  let onRemove: (String) -> Void
  let onRemoveAll: () -> Void

  var body: some View {
    if keywords.isEmpty {
      Text(L10n.searchRecentNone)
        .fonts(.bodySmallMedium)
        .foregroundStyle(Asset.Colors.neutralSubtler.color)
        .frame(maxWidth: .infinity)
        .padding(.top, 80)
    } else {
      ScrollView(.vertical) {
        VStack(spacing: .zero) {
          HStack(spacing: .zero) {
            Text(L10n.searchRecent)
              .fonts(.titleMediumBold)
              .foregroundStyle(Asset.Colors.neutral.color)

            Spacer()

            Button(action: onRemoveAll) {
              Text(L10n.searchDeleteAll)
                .fonts(.bodyMicroMedium)
                .foregroundStyle(Asset.Colors.neutralSubtler.color)
            }
          }
          .padding(EdgeInsets(top: 24, leading: 20, bottom: 8, trailing: 20))

          ForEach(keywords, id: \.self) { keyword in
            HStack(spacing: .zero) {
              Button {
                onSelect(keyword)
              } label: {
                HStack(spacing: 10) {
                  Asset.Images.clock.image
                    .resizable()
                    .frame(width: 18, height: 18)

                  Text(keyword)
                    .fonts(.bodyMiniMedium)
                    .foregroundStyle(Asset.Colors.neutral.color)

                  Spacer()
                }
                .contentShape(Rectangle())
              }

              Button {
                onRemove(keyword)
              } label: {
                Asset.Images.close.image
                  .renderingMode(.template)
                  .resizable()
                  .frame(width: 14, height: 14)
                  .foregroundStyle(Asset.Colors.neutralSubtle.color)
                  .frame(width: 24, height: 24)
                  .contentShape(Rectangle())
              }
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 12)
          }
        }
      }
      .scrollDismissesKeyboard(.immediately)
    }
  }
}
