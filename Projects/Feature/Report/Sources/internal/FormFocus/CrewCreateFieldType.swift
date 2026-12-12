//
//  CrewCreateFieldType.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 크루 만들기에서 키보드 툴바(이전 · 다음 · 닫기)로 옮겨 다니는 입력 칸
enum CrewCreateFieldType: Hashable {
  /// 1/3 그 밖의 임장 대상
  case targetNote
  /// 2/3
  case title
  case capacity
  case fee
  /// 3/3
  case description
  case meetingPlace
  case notice
}
