//
//  CrewHorizontalLine.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

/// 가로 한 줄. 점선 구분선처럼 선 모양을 직접 정할 때 stroke 와 함께 쓴다.
struct CrewHorizontalLine: Shape {
  func path(in rect: CGRect) -> Path {
    var path = Path()
    path.move(to: CGPoint(x: rect.minX, y: rect.midY))
    path.addLine(to: CGPoint(x: rect.maxX, y: rect.midY))
    return path
  }
}
