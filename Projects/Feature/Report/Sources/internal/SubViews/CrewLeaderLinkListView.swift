//
//  CrewLeaderLinkListView.swift
//  Report
//
//  Created by 최수훈 on 10/9/26.
//

import SwiftUI

import UIComponent

/// SNS 링크 입력: 줄마다 이름(버튼 이름)과 주소. 최대 10줄
struct CrewLeaderLinkListView: View {
  
  static let maxCount = 10
  
  @Binding var links: [CrewLeaderLinkInput]
  let focusedField: FocusState<CrewLeaderApplyFieldType?>.Binding
  /// 주소 형식이 틀린 줄
  let invalidLinkIDs: Set<CrewLeaderLinkInput.ID>
  let onAdd: () -> Void
  let onRemove: (CrewLeaderLinkInput.ID) -> Void
  
  var body: some View {
    VStack(alignment: .leading, spacing: 8) {
      ForEach($links) { $link in
        VStack(alignment: .leading, spacing: 6) {
          HStack(spacing: 8) {
            nameMenu($link)
            
            CrewLeaderTextFieldView(
              text: $link.url,
              placeholder: L10n.crewLeaderApplySnsUrlPlaceholder,
              showsClearButton: true
            )
            .formFocusField(focusedField, equals: .link(link.id))
            
            // 마지막 한 줄은 지우지 않고 입력 칸으로 남긴다.
            if links.count > 1 {
              Button {
                onRemove(link.id)
              } label: {
                Asset.Images.delete.image
                  .renderingMode(.template)
                  .resizable()
                  .frame(width: 20, height: 20)
                  .foregroundStyle(Asset.Colors.neutralSubtle.color)
                  .frame(width: 28, height: 48)
              }
            }
          }
          
          if invalidLinkIDs.contains(link.id) {
            Text(L10n.crewLeaderApplySnsInvalid)
              .fonts(.bodyMicroMedium)
              .foregroundStyle(Asset.Colors.critical.color)
          }
        }
      }
      
      if links.count < Self.maxCount {
        Button(action: onAdd) {
          HStack(spacing: 4) {
            Image(systemName: "plus")
              .font(.system(size: 12, weight: .semibold))
            Text(L10n.crewLeaderApplySnsAdd)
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
  
  // MARK: - private method
  
  private func nameMenu(_ link: Binding<CrewLeaderLinkInput>) -> some View {
    Menu {
      ForEach(CrewSnsNameType.allCases, id: \.self) { name in
        Button(name.title) {
          link.wrappedValue.name = name
        }
      }
    } label: {
      HStack(spacing: 4) {
        Text(link.wrappedValue.name.title)
          .fonts(.bodySmallMedium)
          .foregroundStyle(Asset.Colors.neutral.color)
          .lineLimit(1)
        
        Spacer(minLength: 0)
        
        Asset.Images.arrowDownNoShaft.image
          .renderingMode(.template)
          .resizable()
          .frame(width: 16, height: 16)
          .foregroundStyle(Asset.Colors.neutralSubtle.color)
      }
      .padding(.horizontal, 12)
      .frame(width: 104, height: 48)
      .background(Asset.Colors.neutralLight.color)
      .clipShape(RoundedRectangle(cornerRadius: 8))
    }
  }
}
