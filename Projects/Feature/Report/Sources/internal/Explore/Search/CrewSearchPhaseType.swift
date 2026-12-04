//
//  CrewSearchPhaseType.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 검색 화면의 단계. 검색 바는 그대로 두고 아래 내용만 바뀐다.
enum CrewSearchPhaseType {
  /// 검색 전: 최근 검색어 (A7)
  case bridge
  /// 입력 중: 자동완성 (A8)
  case typing
  /// 검색 실행 뒤: 결과 (A9) 또는 결과 없음 (A10)
  case result
}
