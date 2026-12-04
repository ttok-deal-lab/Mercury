//
//  CrewLeaderLinkInput.swift
//  Report
//
//  Created by 최수훈 on 10/9/26.
//

import Foundation

/// 신청 폼의 SNS 링크 한 줄: 이름(버튼 이름)과 주소
struct CrewLeaderLinkInput: Identifiable, Hashable {
  let id: UUID
  var name: CrewSnsNameType
  var url: String

  init(id: UUID = UUID(), name: CrewSnsNameType = .blog, url: String = "") {
    self.id = id
    self.name = name
    self.url = url
  }

  var trimmedURL: String {
    url.trimmingCharacters(in: .whitespacesAndNewlines)
  }
}
