//
//  CrewNoticeWriteView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import AppFoundation
import Domain
import Router
import UIComponent

/// 크루장 공지 작성·수정 (E6-4). 임장일, 모임 장소, 준비사항 변경은 자동 공지라 여기서 쓰지 않아도 된다는 안내를 위에 둔다.
struct CrewNoticeWriteView: View {
  @EnvironmentObject private var coordinator: NavigationCoordinator<FeatureRoute>
  @State private var modelData: CrewNoticeWriteModelData
  /// 글상자는 return 으로 키보드를 내릴 수 없어 키보드 툴바(닫기)를 단다.
  @FocusState private var focusedField: CrewCreateFieldType?

  init(scheduleID: Int, noticeID: Int?, content: String?, noticeUsecase: CrewNoticeUsecasable) {
    self.modelData = CrewNoticeWriteModelData(
      scheduleID: scheduleID,
      noticeID: noticeID,
      content: content,
      noticeUsecase: noticeUsecase
    )
  }

  var body: some View {
    VStack(spacing: .zero) {
      MercuryNavigationBar(modelData.isEditing ? L10n.crewNoticeWriteEditTitle : L10n.crewNoticeWriteTitle) {
        Button {
          coordinator.pop()
        } label: {
          Asset.Images.arrowLeft.image
        }
      }

      ScrollView(.vertical) {
        VStack(alignment: .leading, spacing: 24) {
          guideBox()

          CrewCreateSectionView(title: L10n.crewNoticeWriteLabel, helpTexts: [L10n.crewNoticeWriteHelp]) {
            CrewCreateTextAreaView(
              text: Binding(get: { modelData.content }, set: { modelData.updateContent($0) }),
              placeholder: L10n.crewNoticeWritePlaceholder,
              maxLength: CrewNoticeWriteModelData.maxLength,
              height: 200
            )
            .formFocusField($focusedField, equals: .notice)
          }
        }
        .padding(.horizontal, 20)
        .padding(.top, 16)
        .padding(.bottom, 24)
      }
      .scrollDismissesKeyboard(.interactively)
      .formFocusNavigation($focusedField, order: [.notice])

      CrewBottomButtonBarView {
        CrewButtonView(
          title: modelData.isEditing ? L10n.crewCommonSave : L10n.crewReportRegisterSubmit,
          isEnabled: modelData.canSubmit
        ) {
          Task {
            if await modelData.submit() {
              coordinator.pop()
            }
          }
        }
      }
      .padding(.top, 8)
    }
    .background(Asset.Colors.neutralWhite.color)
    .navigationBarBackButtonHidden()
    .loading(modelData.isLoading)
    .alert(error: $modelData.error)
  }

  // MARK: - private method

  /// '임장일, 모임 장소,\n준비사항 변경은 자동으로 공지돼요.' (쉼표가 든 문구라 항목 이름 키를 이어 붙인다)
  private func guideBox() -> some View {
    HStack(alignment: .top, spacing: 8) {
      Image(systemName: "megaphone")
        .font(.system(size: 13))
        .foregroundStyle(Asset.Colors.primary.color)
        .frame(width: 16, height: 18)

      Text([L10n.crewCreateFieldDate, L10n.crewCreateFieldMeetingPlace].joined(separator: ", ") + ",\n" + L10n.crewNoticeWriteGuide)
        .fonts(.bodyMiniRegular)
        .foregroundStyle(Asset.Colors.neutral.color)
        .fixedSize(horizontal: false, vertical: true)

      Spacer(minLength: 0)
    }
    .padding(.leading, 18)
    .padding(.trailing, 16)
    .padding(.vertical, 12)
    .background(Asset.Colors.neutralLight.color)
    .clipShape(RoundedRectangle(cornerRadius: 8))
  }
}
