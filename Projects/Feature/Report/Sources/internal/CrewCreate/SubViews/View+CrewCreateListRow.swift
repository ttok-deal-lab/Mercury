//
//  View+CrewCreateListRow.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

extension View {
  /// 크루 만들기 1/3 의 List 행: 구분선과 배경 없이 좌우 20
  func crewCreateListRow(top: CGFloat, bottom: CGFloat, horizontal: CGFloat = 20) -> some View {
    self
      .listRowInsets(EdgeInsets(top: top, leading: horizontal, bottom: bottom, trailing: horizontal))
      .listRowSeparator(.hidden)
      .listRowBackground(Color.clear)
  }
}
