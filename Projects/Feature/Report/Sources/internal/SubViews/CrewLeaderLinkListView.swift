//
//  CrewLeaderLinkListView.swift
//  Report
//
//  Created by 최수훈 on 10/9/26.
//

import SwiftUI

import UIComponent

struct CrewLeaderLinkListView: View {
  
  @Binding var links: [CrewLeaderLinkInput]
  let focusedField: FocusState<CrewLeaderApplyFieldType?>.Binding
  let onAdd: () -> Void
  let onRemove: (CrewLeaderLinkInput.ID) -> Void
  
  var body: some View {
    VStack(alignment: .leading, spacing: 8) {
      ForEach($links) { $link in
        HStack(spacing: 8) {
          CrewLeaderTextFieldView(
            text: $link.url,
            placeholder: L10n.reportLeaderProfileLinkPlaceholder,
            showsClearButton: true
          )
          .formFocusField(focusedField, equals: .link(link.id))
          
          // 마지막 한 칸은 지우지 않고 입력 칸으로 남긴다. 내용은 칸 안의 지우기 버튼으로 비운다.
          if links.count > 1 {
            Button {
              onRemove(link.id)
            } label: {
              Asset.Images.delete.image
                .renderingMode(.template)
                .resizable()
                .frame(width: 20, height: 20)
                .foregroundStyle(Asset.Colors.neutralSubtle.color)
                .frame(width: 32, height: 48)
            }
          }
        }
      }
      
      Button(action: onAdd) {
        Text(L10n.reportLeaderProfileLinkAdd)
          .fonts(.bodyMicroMedium)
          .foregroundStyle(Asset.Colors.neutral.color)
          .padding(.horizontal, 12)
          .padding(.vertical, 8)
          .background(Asset.Colors.neutralWeak.color)
          .clipShape(RoundedRectangle(cornerRadius: 8))
      }
    }
  }
}
