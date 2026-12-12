//
//  MyCrewChipView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import UIComponent

/// 참여한 크루 칩 (진행 중, 완료된 임장, 취소/환불). 고른 칩은 진하게 채운다.
struct MyCrewChipView: View {

  let title: String
  let isSelected: Bool
  let onTap: () -> Void

  var body: some View {
    Button(action: onTap) {
      Text(title)
        .fonts(.bodyMiniRegular)
        .foregroundStyle(isSelected ? Asset.Colors.neutralWhite.color : Asset.Colors.neutral.color)
        .padding(.horizontal, 12)
        .frame(height: 34)
        .background(isSelected ? Asset.Colors.neutral.color : Asset.Colors.neutralWhite.color)
        .clipShape(Capsule())
        .overlay {
          if !isSelected {
            Capsule()
              .stroke(Asset.Colors.neutralMuted.color, lineWidth: 1)
          }
        }
    }
    .buttonStyle(.plain)
  }
}
