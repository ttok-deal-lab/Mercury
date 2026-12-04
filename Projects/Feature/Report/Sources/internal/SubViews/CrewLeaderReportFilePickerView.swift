//
//  CrewLeaderReportFilePickerView.swift
//  Report
//
//  Created by 최수훈 on 10/9/26.
//

import SwiftUI
import UniformTypeIdentifiers

import UIComponent

/// 포트폴리오 파일 고르기 (PDF 만, 서버 API 5판)
struct CrewLeaderReportFilePickerView: View {
  
  @Binding var fileURL: URL?
  /// 이미 올린 파일 이름 (프로필 수정). 새로 고르기 전까지 보여준다.
  var existingFileName: String?
  @State private var isImporterPresented: Bool = false
  
  private var fileName: String? {
    fileURL?.lastPathComponent ?? existingFileName
  }
  
  var body: some View {
    HStack(spacing: 8) {
      Text(fileName ?? L10n.reportLeaderProfileReportPlaceholder)
        .fonts(.bodyMediumRegular)
        .foregroundStyle(fileName == nil ? Asset.Colors.neutralSubtle.color : Asset.Colors.neutral.color)
        .lineLimit(1)
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 16)
        .frame(height: 46)
        .background(Asset.Colors.neutralLight.color)
        .clipShape(RoundedRectangle(cornerRadius: 10))
      
      Button {
        isImporterPresented = true
      } label: {
        Text(L10n.crewLeaderApplyFileSelect)
          .fonts(.bodySmallRegular)
          .foregroundStyle(Asset.Colors.neutral.color)
          .padding(.horizontal, 12)
          .frame(height: 44)
          .background(Asset.Colors.neutralWeak.color)
          .clipShape(RoundedRectangle(cornerRadius: 10))
      }
    }
    .fileImporter(isPresented: $isImporterPresented, allowedContentTypes: [.pdf]) { result in
      if case .success(let url) = result {
        fileURL = url
      }
    }
  }
}
