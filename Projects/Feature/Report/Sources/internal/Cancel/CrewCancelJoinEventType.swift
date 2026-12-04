//
//  CrewCancelJoinEventType.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 참가 취소 화면(C4-1)이 팝업이나 이동으로 알려야 하는 일
enum CrewCancelJoinEventType: Equatable {
  case cancelled
  /// 취소할 수 없어요 (모집 마감 뒤)
  case notCancellable
}
