//
//  CrewDetailBottomBarView.swift
//  Report
//
//  Created by 최수훈 on 12/4/26.
//

import SwiftUI

import UIComponent

/// 크루 상세 하단 버튼 영역. 상태 표의 '크루 상세 하단 버튼' 열을 그대로 그린다.
struct CrewDetailBottomBarView: View {

  let action: CrewDetailBottomActionType
  /// 주 버튼 (결제하기, 참가 신청하기 등)
  let onPrimary: () -> Void
  /// 보조 버튼 (결제 대기의 신청 취소)
  var onSecondary: () -> Void = { }

  var body: some View {
    if let primaryTitle = action.primaryTitle {
      CrewBottomButtonBarView {
        if let secondaryTitle = action.secondaryTitle {
          CrewButtonView(title: secondaryTitle, style: .secondary, action: onSecondary)
        }
        CrewButtonView(
          title: primaryTitle,
          style: action.primaryStyle,
          isEnabled: action.isEnabled,
          action: onPrimary
        )
      }
    }
  }
}
