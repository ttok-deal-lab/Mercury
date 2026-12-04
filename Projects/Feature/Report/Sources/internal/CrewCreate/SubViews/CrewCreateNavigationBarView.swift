//
//  CrewCreateNavigationBarView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import UIComponent

/// 크루 만들기 상단: 뒤로, 제목, 오른쪽 단계(1/3)
struct CrewCreateNavigationBarView: View {

  let title: String
  /// 1~3. nil 이면 단계 표시 없음
  var step: Int?
  let onBack: () -> Void

  var body: some View {
    MercuryNavigationBar(title) {
      Button(action: onBack) {
        Asset.Images.arrowLeft.image
      }
    } rightButtons: {
      if let step {
        Text(verbatim: "\(step)/3")
          .fonts(.bodyMediumRegular)
          .foregroundStyle(Asset.Colors.neutralSubtler.color)
      }
    }
  }
}
