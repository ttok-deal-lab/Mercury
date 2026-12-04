//
//  CrewLeaderRegionChipsView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import UIComponent

/// 활동 지역 칩. 칩의 x 로 빼고, '추가' 로 지역 시트를 연다.
struct CrewLeaderRegionChipsView: View {
  
  let selections: [ReportCrewRegionSelection]
  let onRemove: (ReportCrewRegionSelection) -> Void
  let onAdd: () -> Void
  
  var body: some View {
    CrewFlowLayout(spacing: 8, lineSpacing: 8) {
      ForEach(selections) { selection in
        Button {
          onRemove(selection)
        } label: {
          HStack(spacing: 6) {
            Text(CrewLeaderApplyDetailModelData.regionName(selection))
              .fonts(.bodyMiniMedium)
              .foregroundStyle(Asset.Colors.neutral.color)
            
            Asset.Images.close.image
              .renderingMode(.template)
              .resizable()
              .frame(width: 12, height: 12)
              .foregroundStyle(Asset.Colors.neutralSubtle.color)
          }
          .padding(.horizontal, 12)
          .frame(height: 36)
          .overlay {
            RoundedRectangle(cornerRadius: 8)
              .stroke(Asset.Colors.gray100BorderDefault.color, lineWidth: 1)
          }
        }
      }
      
      Button(action: onAdd) {
        HStack(spacing: 4) {
          Image(systemName: "plus")
            .font(.system(size: 12, weight: .semibold))
          Text(L10n.crewLeaderApplyAdd)
            .fonts(.bodyMiniMedium)
        }
        .foregroundStyle(Asset.Colors.neutral.color)
        .padding(.horizontal, 12)
        .frame(height: 36)
        .background(Asset.Colors.neutralLight.color)
        .clipShape(RoundedRectangle(cornerRadius: 8))
      }
    }
  }
}
