//
//  CrewLeaderFormModeType.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 크루장 신청 폼(D2)을 프로필 수정(D7)에도 쓴다. 항목은 같고 소개와 버튼만 다르다.
enum CrewLeaderFormModeType: Hashable {
  /// 신청 (D2)
  case apply
  /// 프로필 수정 (D7). 소개는 대표 소개 템플릿 카드로 보여주고 소개 템플릿에서 고친다.
  case edit
}
