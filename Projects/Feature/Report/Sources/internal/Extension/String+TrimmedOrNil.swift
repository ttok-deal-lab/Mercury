//
//  String+TrimmedOrNil.swift
//  Report
//
//  Created by 최수훈 on 10/18/26.
//

import Foundation

extension String {
  /// 앞뒤 공백을 지운 값. 비어 있으면 nil (선택 입력을 서버에 보내지 않을 때 쓴다).
  var trimmedOrNil: String? {
    let trimmed = trimmingCharacters(in: .whitespacesAndNewlines)
    return trimmed.isEmpty ? nil : trimmed
  }
}
