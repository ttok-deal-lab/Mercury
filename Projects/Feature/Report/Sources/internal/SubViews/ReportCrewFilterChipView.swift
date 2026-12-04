//
//  ReportCrewFilterChipView.swift
//  Report
//
//  Created by 최수훈 on 10/25/26.
//

import SwiftUI

import UIComponent

/// 목록 필터 칩. 홈 필터 칩(AuctionFilterButton) 과 같은 스타일로, 선택(값이 걸린) 상태면 검정으로 채운다.
struct ReportCrewFilterChipView: View {

  let title: String
  let isSelected: Bool
  /// 토글 칩은 선택 시 앞에 체크, 시트를 여는 칩은 뒤에 화살표를 붙인다.
  var showsCheck: Bool = false
  var showsChevron: Bool = true
  /// 포인트 내역, 알림의 구분 칩은 Regular 14 (피그마 D0-2, C10)
  var titleFont: MercuryFont = .bodyMiniMedium
  let onTap: () -> Void

  private var contentColor: Color {
    isSelected ? Asset.Colors.neutralWhite.color : Asset.Colors.neutral.color
  }

  var body: some View {
    Button {
      onTap()
    } label: {
      HStack(spacing: 4) {
        if showsCheck && isSelected {
          chipIcon(Asset.Images.check.image)
        }

        Text(title)
          .fonts(titleFont)
          .foregroundStyle(contentColor)
          .lineLimit(1)

        if showsChevron {
          chipIcon(Asset.Images.arrowDownNoShaft.image)
        }
      }
      .padding(.vertical, 8)
      .padding(.horizontal, 12)
      .overlay {
        Capsule()
          .stroke(style: .init(lineWidth: 1))
          .foregroundStyle(isSelected ? .clear : Asset.Colors.gray150.color)
      }
      .background(isSelected ? Asset.Colors.neutral.color : .clear)
      .clipShape(Capsule())
    }
  }

  private func chipIcon(_ image: Image) -> some View {
    image
      .renderingMode(.template)
      .resizable()
      .foregroundStyle(contentColor)
      .frame(width: 16, height: 16)
  }
}
