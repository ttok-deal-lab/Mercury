//
//  CrewLeaderReportFileCardView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import UIComponent

/// 산 보고서의 파일 (C8): 이름, 크기, 열기(전체 뷰어), 다운로드
struct CrewLeaderReportFileCardView: View {

  let fileName: String
  /// 바이트. 모르면 nil
  let fileSize: Int?
  let isDownloading: Bool
  let onOpen: () -> Void
  let onDownload: () -> Void

  var body: some View {
    HStack(spacing: 12) {
      Image(systemName: "doc.text")
        .font(.system(size: 18, weight: .regular))
        .foregroundStyle(Asset.Colors.neutralSubtler.color)
        .frame(width: 22)

      VStack(alignment: .leading, spacing: 4) {
        Text(fileName)
          .fonts(.bodyMediumRegular)
          .foregroundStyle(Asset.Colors.neutral.color)
          .lineLimit(1)
          .truncationMode(.middle)

        if let fileSize {
          Text(Self.sizeText(fileSize))
            .fonts(.bodyMiniRegular)
            .foregroundStyle(Asset.Colors.neutralSubtler.color)
        }
      }

      Spacer(minLength: 0)

      CrewButtonView(title: L10n.crewLeaderReportOpen, style: .secondary, size: .small, isFullWidth: false, action: onOpen)

      CrewButtonView(
        title: L10n.crewLeaderReportDownload,
        size: .small,
        isEnabled: !isDownloading,
        isFullWidth: false,
        action: onDownload
      )
    }
    .padding(.horizontal, 16)
    .padding(.vertical, 18)
    .background(Asset.Colors.neutralWhite.color)
    .clipShape(RoundedRectangle(cornerRadius: 12))
    .overlay {
      RoundedRectangle(cornerRadius: 12)
        .stroke(Asset.Colors.gray150.color, lineWidth: 1)
    }
  }

  /// 예) 4.2MB. 1MB 보다 작으면 KB
  static func sizeText(_ bytes: Int) -> String {
    let megabytes = Double(bytes) / 1_048_576
    if megabytes >= 1 {
      return String(format: "%.1fMB", megabytes)
    }
    return String(format: "%.0fKB", max(Double(bytes) / 1_024, 1))
  }
}
