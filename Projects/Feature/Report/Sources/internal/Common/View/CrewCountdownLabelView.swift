//
//  CrewCountdownLabelView.swift
//  Report
//
//  Created by 최수훈 on 12/4/26.
//

import SwiftUI

import UIComponent

/// 카운트다운 라벨. 결제 남은 시간만 매초 다시 그린다.
struct CrewCountdownLabelView: View {

  let countdown: CrewCountdownType
  var size: CrewLabelSizeType = .small

  var body: some View {
    if case .payment = countdown {
      TimelineView(.periodic(from: .now, by: 1)) { context in
        CrewStatusLabelView(title: countdown.title(now: context.date), tone: countdown.tone, size: size)
          .monospacedDigit()
      }
    } else {
      CrewStatusLabelView(title: countdown.title(), tone: countdown.tone, size: size)
    }
  }
}
