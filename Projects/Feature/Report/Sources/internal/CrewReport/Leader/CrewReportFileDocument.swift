//
//  CrewReportFileDocument.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI
import UniformTypeIdentifiers

/// 내려받은 보고서 PDF 를 '파일에 저장' 창으로 넘기는 문서
struct CrewReportFileDocument: FileDocument {
  static let readableContentTypes: [UTType] = [.pdf]

  let data: Data

  init(data: Data) {
    self.data = data
  }

  init(configuration: ReadConfiguration) throws {
    data = configuration.file.regularFileContents ?? Data()
  }

  func fileWrapper(configuration: WriteConfiguration) throws -> FileWrapper {
    FileWrapper(regularFileWithContents: data)
  }
}
