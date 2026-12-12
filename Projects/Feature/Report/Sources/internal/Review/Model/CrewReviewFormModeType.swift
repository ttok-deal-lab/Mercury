//
//  CrewReviewFormModeType.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 임장 리뷰 화면이 하는 일: 새로 쓰기(C9) 또는 쓴 리뷰 고치기(C9-1)
enum CrewReviewFormModeType: Equatable {
  /// 참가(match) 하나에 리뷰 하나
  case write(matchID: Int)
  case edit(reviewID: Int)

  var isEditing: Bool {
    if case .edit = self { return true }
    return false
  }
}
