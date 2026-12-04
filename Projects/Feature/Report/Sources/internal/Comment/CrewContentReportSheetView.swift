//
//  CrewContentReportSheetView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import UIComponent

/// 신고하기 시트 (B1-4). 기타를 고르면 행이 펼쳐지며 사유 입력 칸이 나온다 (B1-4-1).
struct CrewContentReportSheetView: View {
  @Environment(\.dismiss) private var dismiss
  @State private var modelData: CrewContentReportModelData
  @FocusState private var isNoteFocused: Bool
  /// 제목과 사유 목록의 높이. 시트 높이를 내용에 맞춘다.
  @State private var contentHeight: CGFloat = 0

  /// 손잡이 34 + 아래 버튼 영역 (위 28, 버튼 56, 아래 12) + 바닥 여백 30
  private static let chromeHeight: CGFloat = 34 + 96 + 30

  init(target: CrewContentReportTarget, communityUsecase: CrewCommunityUsecasable) {
    self.modelData = CrewContentReportModelData(target: target, communityUsecase: communityUsecase)
  }

  /// 기타 입력 중 키보드가 올라오면 시트가 화면 안으로 줄어든다.
  /// 고정 높이 시트는 위가 잘리므로 사유 목록을 스크롤로 감싸 줄어들 수 있게 한다.
  var body: some View {
    VStack(alignment: .leading, spacing: .zero) {
      Capsule()
        .fill(Asset.Colors.neutralMuted.color)
        .frame(width: 40, height: 4)
        .frame(maxWidth: .infinity)
        .padding(.top, 6)
        .padding(.bottom, 24)

      ScrollView(.vertical) {
        VStack(alignment: .leading, spacing: .zero) {
          header()

          ForEach(CrewContentReportReasonType.allCases, id: \.self) { reason in
            reasonRow(reason)
          }
        }
        .onGeometryChange(for: CGFloat.self) { geometry in
          geometry.size.height
        } action: { height in
          contentHeight = height
        }
        // 입력 칸 밖을 누르면 키보드를 내린다. 사유 행은 자기 탭을 먼저 받는다.
        .contentShape(Rectangle())
        .onTapGesture {
          isNoteFocused = false
        }
      }
      .scrollBounceBehavior(.basedOnSize)
      .scrollDismissesKeyboard(.interactively)

      CrewButtonView(title: L10n.crewCommentReport, isEnabled: modelData.canSubmit) {
        isNoteFocused = false
        Task {
          if await modelData.submit() {
            dismiss()
          }
        }
      }
      .padding(.horizontal, 20)
      .padding(.top, 28)
      .padding(.bottom, 12)

      Spacer(minLength: 0)
    }
    .background(Asset.Colors.neutralWhite.color)
    .presentationDetents(contentHeight == 0 ? [.medium] : [.height(contentHeight + Self.chromeHeight)])
    .presentationCornerRadius(20)
    .presentationDragIndicator(.hidden)
    .alert(error: $modelData.error)
    .animation(.snappy(duration: 0.2), value: modelData.isEtcSelected)
  }

  // MARK: - private method

  private func header() -> some View {
    VStack(alignment: .leading, spacing: .zero) {
      HStack(spacing: .zero) {
        Text(L10n.crewCommentReport)
          .fonts(.titleLargeBold)
          .foregroundStyle(Asset.Colors.neutral.color)

        Spacer(minLength: 8)

        Button {
          dismiss()
        } label: {
          Asset.Images.close.image
            .renderingMode(.template)
            .resizable()
            .scaledToFit()
            .frame(width: 16, height: 16)
            .foregroundStyle(Asset.Colors.neutralSubtler.color)
            .frame(width: 32, height: 32)
            .contentShape(Rectangle())
        }
        .padding(.trailing, -8)
      }
      .padding(.top, -10)

      HStack(spacing: 8) {
        Text(modelData.target.authorName)
          .fonts(.bodyMiniMedium)
          .foregroundStyle(Asset.Colors.neutral.color)
          .layoutPriority(1)

        Text(modelData.target.content)
          .fonts(.bodyMiniRegular)
          .foregroundStyle(Asset.Colors.neutralSubtler.color)
      }
      .lineLimit(1)
      .padding(.top, 14)
    }
    .padding(.horizontal, 20)
    .padding(.bottom, 16)
  }

  private func reasonRow(_ reason: CrewContentReportReasonType) -> some View {
    let isSelected = modelData.selectedReason == reason
    return VStack(alignment: .leading, spacing: .zero) {
      Button {
        modelData.select(reason)
        isNoteFocused = reason == .etc
      } label: {
        HStack(spacing: .zero) {
          Text(reason.title)
            .fonts(.bodyLargeMedium)
            .foregroundStyle(Asset.Colors.neutral.color)

          Spacer()

          ReportCrewCheckIconView(isSelected: isSelected)
        }
        .padding(.horizontal, 20)
        .frame(height: 56)
        .contentShape(Rectangle())
      }

      if reason == .etc, isSelected {
        noteField()
          .padding(.horizontal, 20)
          .padding(.bottom, 16)
      }
    }
    .background(isSelected ? Asset.Colors.neutralLight.color : .clear)
  }

  private func noteField() -> some View {
    VStack(alignment: .trailing, spacing: 8) {
      TextField(
        "",
        text: $modelData.note,
        prompt: Text(L10n.crewContentReportEtcPlaceholder).foregroundStyle(Asset.Colors.neutralSubtle.color),
        axis: .vertical
      )
      .fonts(.bodyMediumMedium)
      .foregroundStyle(Asset.Colors.neutral.color)
      .lineLimit(2...4)
      .focused($isNoteFocused)
      .frame(maxWidth: .infinity, alignment: .topLeading)
      .onChange(of: modelData.note) {
        modelData.limitNote()
      }

      Text("\(modelData.note.count)/\(CrewContentReportModelData.noteLimit)")
        .fonts(.bodyMicroMedium)
        .foregroundStyle(Asset.Colors.neutralSubtle.color)
    }
    .padding(.horizontal, 16)
    .padding(.top, 12)
    .padding(.bottom, 12)
    .frame(minHeight: 92, alignment: .top)
    .background(Asset.Colors.neutralWhite.color)
    .clipShape(RoundedRectangle(cornerRadius: 12))
    .overlay {
      RoundedRectangle(cornerRadius: 12)
        .stroke(isNoteFocused ? Asset.Colors.primary.color : Asset.Colors.neutralMuted.color, lineWidth: 1)
    }
  }
}
