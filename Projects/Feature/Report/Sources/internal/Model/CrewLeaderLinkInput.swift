//
//  CrewLeaderLinkInput.swift
//  Report
//
//  Created by 최수훈 on 10/9/26.
//

import Foundation

/// 신청, 수정 폼의 SNS 링크 한 줄: 이름(크루장 프로필의 버튼 이름)과 주소.
/// 이름은 미리 정한 것 중에 고르지만, 서버에 저장된 다른 이름도 그대로 보존한다.
struct CrewLeaderLinkInput: Identifiable, Hashable {
  let id: UUID
  var name: String
  var url: String

  init(id: UUID = UUID(), name: String = CrewSnsNameType.blog.title, url: String = "") {
    self.id = id
    self.name = name
    self.url = url
  }

  var trimmedURL: String {
    url.trimmingCharacters(in: .whitespacesAndNewlines)
  }
}
