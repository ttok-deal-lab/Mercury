//
//  CrewCancelReasonView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import UIComponent

/// 취소 사유 (선택). 기타를 고르면 입력 칸이 펼쳐진다.
struct CrewCancelReasonView: View {

  let selected: CrewCancelReasonType?
  let note: String
  let noteLimit: Int
  let onSelect: (CrewCancelReasonType) -> Void
  let onNoteChange: (String) -> Void
  /// 화면이 빈 곳을 누르면 입력을 마칠 수 있게 포커스를 밖에서 받는다.
  var isNoteFocused: FocusState<Bool>.Binding

  var body: some View {
    VStack(alignment: .leading, spacing: .zero) {
      titleText
        .fonts(.titleMediumBold)
        .padding(.bottom, 20)

      VStack(alignment: .leading, spacing: 18) {
        ForEach(CrewCancelReasonType.allCases, id: \.self) { reason in
          option(reason)
        }
      }

      if selected == .etc {
        noteField()
          .padding(.top, 12)
      }
    }
    // 기타를 고르면 바로 입력할 수 있게 입력 칸에 커서를 둔다. 키보드가 올라오면 스크롤이 입력 칸을 보여준다.
    .onChange(of: selected) { _, selected in
      isNoteFocused.wrappedValue = selected == .etc
    }
  }

  // MARK: - private method

  /// '(선택)' 은 한 단계 옅게 보여준다.
  private var titleText: Text {
    let title = L10n.crewCancelReasonTitle
    guard let range = title.range(of: " (") else {
      return Text(title).foregroundStyle(Asset.Colors.neutral.color)
    }
    return Text(title[..<range.lowerBound]).foregroundStyle(Asset.Colors.neutral.color)
      + Text(title[range.lowerBound...]).foregroundStyle(Asset.Colors.neutralSubtle.color)
  }

  private func option(_ reason: CrewCancelReasonType) -> some View {
    Button {
      onSelect(reason)
    } label: {
      HStack(spacing: 12) {
        radioIcon(isOn: selected == reason)

        Text(title(of: reason))
          .fonts(.bodyMediumRegular)
          .foregroundStyle(Asset.Colors.neutral.color)

        Spacer(minLength: 0)
      }
      .contentShape(Rectangle())
    }
    .buttonStyle(.plain)
  }

  /// 고른 사유는 파란 체크, 고르지 않은 사유는 빈 원 (와이어프레임 Controls/Radio)
  @ViewBuilder
  private func radioIcon(isOn: Bool) -> some View {
    if isOn {
      Asset.Images.roundCheck.image
        .resizable()
        .frame(width: 20, height: 20)
    } else {
      Circle()
        .stroke(Asset.Colors.neutralMuted.color, lineWidth: 1.5)
        .frame(width: 20, height: 20)
    }
  }

  private func noteField() -> some View {
    VStack(alignment: .trailing, spacing: 6) {
      TextField(
        L10n.crewCancelReasonPlaceholder,
        text: Binding(get: { note }, set: onNoteChange),
        axis: .vertical
      )
      .lineLimit(3...6)
      .focused(isNoteFocused)
      .fonts(.bodySmallRegular)
      .foregroundStyle(Asset.Colors.neutral.color)
      .padding(14)
      .overlay {
        RoundedRectangle(cornerRadius: 8)
          .stroke(Asset.Colors.neutralMuted.color, lineWidth: 1)
      }

      Text("\(note.count)/\(noteLimit)")
        .fonts(.bodyMicroRegular)
        .foregroundStyle(Asset.Colors.neutralSubtle.color)
        .monospacedDigit()
    }
  }

  private func title(of reason: CrewCancelReasonType) -> String {
    switch reason {
    case .scheduleConflict: L10n.crewCancelReasonSchedule
    case .joinedOther: L10n.crewCancelReasonOtherCrew
    case .etc: L10n.crewCancelReasonEtc
    }
  }
}
