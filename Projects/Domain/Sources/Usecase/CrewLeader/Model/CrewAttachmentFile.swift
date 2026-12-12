//
//  CrewAttachmentFile.swift
//  Domain
//
//  Created by 최수훈 on 10/18/26.
//

import Foundation

/// 업로드할 파일. 크기 제한은 서버 정책(5MB) 을 따른다.
public struct CrewAttachmentFile: Sendable {
  public static let maxByteCount = 5 * 1024 * 1024
  
  public let fileName: String
  public let mimeType: String
  public let data: Data
  
  public init(fileName: String, mimeType: String, data: Data) {
    self.fileName = fileName
    self.mimeType = mimeType
    self.data = data
  }
}
