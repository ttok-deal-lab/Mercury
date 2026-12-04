//
//  CrewReportFileURL.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 보고서 PDF 를 앱 뷰어에서 여는 서명 URL. 만료되면 다시 받아야 한다.
public struct CrewReportFileURL: Sendable, Equatable {
  public let url: URL
  public let expiresAt: Date?
  /// 이 파일의 쪽 수 (미리보기는 미리보기 쪽 수)
  public let pageCount: Int?

  public init(url: URL, expiresAt: Date?, pageCount: Int?) {
    self.url = url
    self.expiresAt = expiresAt
    self.pageCount = pageCount
  }
}
