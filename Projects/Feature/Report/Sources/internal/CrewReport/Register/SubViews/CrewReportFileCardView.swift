//
//  CrewReportFileCardView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI
import UniformTypeIdentifiers

import Domain
import UIComponent

/// 보고서 PDF 고르기 (E7, 크루원 보고서 제출 C6 과 같은 입력). 고른 뒤에는 파일 이름, 크기, 지우기 버튼을 보인다.
struct CrewReportFileCardView: View {
  let file: CrewAttachmentFile?
  let onPick: (URL) -> Void
  let onRemove: () -> Void
  @State private var isImporterPresented = false

  var body: some View {
    HStack(spacing: 12) {
      Image(systemName: "doc.text")
        .font(.system(size: 18, weight: .regular))
        .foregroundStyle(Asset.Colors.neutralSubtler.color)
        .frame(width: 24, height: 24)

      if let file {
        VStack(alignment: .leading, spacing: 0) {
          Text(file.fileName)
            .fonts(.bodyMediumRegular)
            .foregroundStyle(Asset.Colors.neutral.color)
            .lineLimit(1)
            .truncationMode(.middle)
          Text(Self.fileSize(file.data.count))
            .fonts(.bodyMiniRegular)
            .foregroundStyle(Asset.Colors.neutralSubtler.color)
        }
        Spacer(minLength: 8)
        Button(action: onRemove) {
          Asset.Images.close.image
            .resizable()
            .renderingMode(.template)
            .foregroundStyle(Asset.Colors.neutralSubtle.color)
            .frame(width: 20, height: 20)
            .padding(4)
        }
        .buttonStyle(.plain)
      } else {
        Text(L10n.crewReportRegisterFilePlaceholder)
          .fonts(.bodyMediumRegular)
          .foregroundStyle(Asset.Colors.neutralSubtle.color)
        Spacer(minLength: 0)
      }
    }
    .padding(.leading, 20)
    .padding(.trailing, 14)
    .frame(height: 64)
    .background(Asset.Colors.neutralLight.color)
    .clipShape(RoundedRectangle(cornerRadius: 12))
    .contentShape(Rectangle())
    .onTapGesture {
      // 파일을 고른 뒤에는 지우기 버튼으로 바꾼다 (실수로 다시 열리지 않게).
      if file == nil { isImporterPresented = true }
    }
    .fileImporter(isPresented: $isImporterPresented, allowedContentTypes: [.pdf]) { result in
      if case .success(let url) = result {
        onPick(url)
      }
    }
  }

  /// 예) 4.2MB
  private static func fileSize(_ byteCount: Int) -> String {
    String(format: "%.1fMB", Double(byteCount) / 1_048_576)
  }
}
