//
//  ReportCrewCheckIconView.swift
//  Report
//
//  Created by 최수훈 on 10/25/26.
//

import SwiftUI

import UIComponent

/// 시트 항목의 선택 표시. 빈 원 에셋이 없어 미선택은 테두리 원으로 그린다.
struct ReportCrewCheckIconView: View {

  let isSelected: Bool

  var body: some View {
    if isSelected {
      Asset.Images.roundCheck.image
        .resizable()
        .frame(width: 20, height: 20)
    } else {
      Circle()
        .stroke(Asset.Colors.gray200BorderDark.color, lineWidth: 1)
        .frame(width: 20, height: 20)
    }
  }
}
