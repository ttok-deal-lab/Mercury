//
//  CrewSearchBarView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import UIComponent

/// 검색 바 (Top/Search 60): ←, 입력 칸 42 r10, 닫기
struct CrewSearchBarView: View {

  @Binding var text: String
  var isFocused: FocusState<Bool>.Binding
  let onBack: () -> Void
  let onClose: () -> Void
  let onSubmit: () -> Void

  /// 같은 종류 나열은 쉼표로 잇는다. 시트 값에는 쉼표를 넣을 수 없어 코드에서 잇는다.
  private var placeholder: String {
    [L10n.reportCrewListRegion, L10n.crewSearchPlaceholderCrew, L10n.crewSearchPlaceholderLeader].joined(separator: ", ")
  }

  var body: some View {
    HStack(spacing: 8) {
      Button(action: onBack) {
        Asset.Images.arrowLeft.image
      }

      HStack(spacing: 8) {
        ZStack(alignment: .leading) {
          if text.isEmpty {
            Text(placeholder)
              .fonts(.bodyMediumMedium)
              .foregroundStyle(Asset.Colors.neutralSubtle.color)
              .lineLimit(1)
          }

          TextField("", text: $text)
            .fonts(.bodyMediumMedium)
            .foregroundStyle(Asset.Colors.neutral.color)
            .focused(isFocused)
            .submitLabel(.search)
            .textInputAutocapitalization(.never)
            .autocorrectionDisabled()
            .onSubmit(onSubmit)
        }

        if !text.isEmpty, isFocused.wrappedValue {
          Button {
            text = ""
          } label: {
            Asset.Images.close.image
              .renderingMode(.template)
              .resizable()
              .frame(width: 10, height: 10)
              .foregroundStyle(Asset.Colors.neutralWhite.color)
              .frame(width: 18, height: 18)
              .background(Asset.Colors.neutralSubtle.color)
              .clipShape(Circle())
          }
        }
      }
      .padding(.horizontal, 16)
      .frame(height: 42)
      .background(Asset.Colors.neutralLight.color)
      .clipShape(RoundedRectangle(cornerRadius: 10))

      Button(action: onClose) {
        Text(L10n.commonClose)
          .fonts(.bodyMediumMedium)
          .foregroundStyle(Asset.Colors.neutral.color)
      }
    }
    .padding(.horizontal, 12)
    .frame(height: 60)
  }
}
