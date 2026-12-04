//
//  CrewDetailDividerView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import UIComponent

/// 섹션 사이 10pt 띠
struct CrewDetailDividerView: View {

  var body: some View {
    Rectangle()
      .fill(Asset.Colors.neutralWeak.color)
      .frame(height: 10)
  }
}
