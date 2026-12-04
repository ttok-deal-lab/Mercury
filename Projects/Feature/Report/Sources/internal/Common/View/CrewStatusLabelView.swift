//
//  CrewStatusLabelView.swift
//  Report
//
//  Created by 최수훈 on 12/4/26.
//

import SwiftUI

import UIComponent

/// 상태 라벨. 색은 tone 으로만 정한다.
struct CrewStatusLabelView: View {

  let title: String
  let tone: CrewLabelToneType
  var size: CrewLabelSizeType = .small

  var body: some View {
    Text(title)
      .fonts(size.font)
      .foregroundStyle(tone.textColor)
      .padding(.vertical, 3)
      .padding(.horizontal, 6)
      .background(tone.backgroundColor)
      .clipShape(RoundedRectangle(cornerRadius: size.cornerRadius))
  }
}
