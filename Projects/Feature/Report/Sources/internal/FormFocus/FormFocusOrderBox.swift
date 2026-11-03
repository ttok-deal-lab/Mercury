//
//  FormFocusOrderBox.swift
//  Report
//
//  Created by 최수훈 on 10/18/26.
//

import Foundation

/// 키보드 툴바 버튼이 최신 필드 순서를 읽도록 감싸는 참조 타입
final class FormFocusOrderBox<Field: Hashable> {
  var fields: [Field] = []
}
