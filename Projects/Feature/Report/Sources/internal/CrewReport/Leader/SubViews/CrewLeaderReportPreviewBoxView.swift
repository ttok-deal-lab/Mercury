//
//  CrewLeaderReportPreviewBoxView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import UIComponent

/// 사기 전 미리보기 (C7): 소개 글과 '앞 n쪽 보기', 구매 뒤 파일을 받을 수 있다는 안내
struct CrewLeaderReportPreviewBoxView: View {

  let previewText: String?
  /// 미리보기 쪽 수. 0 이면 '앞 n쪽 보기' 가 없다.
  let previewPageCount: Int
  let onOpenPreview: () -> Void

  var body: some View {
    VStack(alignment: .leading, spacing: .zero) {
      HStack(spacing: 8) {
        Text(L10n.crewTemplatePreview)
          .fonts(.bodyMiniBold)
          .foregroundStyle(Asset.Colors.primary.color)

        Spacer(minLength: 0)

        if previewPageCount > 0 {
          Button(action: onOpenPreview) {
            HStack(spacing: 4) {
              Text(L10n.crewLeaderReportPreviewPages(previewPageCount))
                .fonts(.bodyMiniRegular)
              Asset.Images.arrowRightNoShaftGray.image
                .renderingMode(.template)
                .resizable()
                .scaledToFit()
                .frame(width: 14, height: 14)
            }
            .foregroundStyle(Asset.Colors.primary.color)
            .contentShape(Rectangle())
          }
        }
      }

      if let previewText = previewText?.trimmedOrNil {
        // 줄 간격 26 (피그마). fonts 가 정하는 줄 간격보다 안쪽에 두어야 적용된다.
        Text(previewText)
          .lineSpacing(7)
          .fonts(.bodyMediumRegular)
          .foregroundStyle(Asset.Colors.neutral.color)
          .frame(maxWidth: .infinity, alignment: .leading)
          .fixedSize(horizontal: false, vertical: true)
          .padding(.top, 12)
      }

      CrewHorizontalLine()
        .stroke(Asset.Colors.neutralMuted.color, style: StrokeStyle(lineWidth: 1, dash: [3, 3]))
        .frame(height: 1)
        .padding(.top, 16)

      HStack(alignment: .top, spacing: 8) {
        Image(systemName: "lock")
          .font(.system(size: 12, weight: .medium))
          .foregroundStyle(Asset.Colors.neutralSubtler.color)
          .frame(width: 14, height: 18)

        Text(L10n.crewLeaderReportPurchaseGuide)
          .fonts(.bodyMiniRegular)
          .foregroundStyle(Asset.Colors.neutralSubtler.color)
          .fixedSize(horizontal: false, vertical: true)
      }
      .padding(.top, 13)
    }
    .padding(.horizontal, 16)
    .padding(.top, 16)
    .padding(.bottom, 20)
    .frame(maxWidth: .infinity, alignment: .leading)
    .background(Asset.Colors.neutralLight.color)
    .clipShape(RoundedRectangle(cornerRadius: 12))
  }
}

