//
//  NicknameEditView.swift
//  MyPage
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import AppFoundation
import Domain
import Router
import UIComponent

/// 닉네임 변경 (D0-1)
struct NicknameEditView: View {
  @EnvironmentObject private var coordinator: NavigationCoordinator<FeatureRoute>
  @State private var modelData: NicknameEditModelData
  @State private var error: Error?
  @FocusState private var isFocused: Bool

  init(nickname: String, mypageUsecase: MyPageUsecasable) {
    self.modelData = NicknameEditModelData(nickname: nickname, mypageUsecase: mypageUsecase)
  }

  var body: some View {
    VStack(alignment: .leading, spacing: 0) {
      MercuryNavigationBar(L10n.crewMypageNicknameTitle) {
        Button {
          coordinator.pop()
        } label: {
          Asset.Images.arrowLeft.image
        }
      }

      ScrollView {
        VStack(alignment: .leading, spacing: 0) {
          Text(L10n.crewMypageNicknameLabel)
            .fonts(.bodyMiniBold)
            .foregroundStyle(Asset.Colors.neutral.color)
            .padding(.bottom, 12)
            .allowsHitTesting(false)

          inputField()
            .padding(.bottom, 8)

          helperTexts()
            .padding(.bottom, 24)
            .allowsHitTesting(false)

          noticeBox()
            .allowsHitTesting(false)
        }
        .padding(.top, 16)
        .padding(.horizontal, 20)
        .frame(maxWidth: .infinity, alignment: .leading)
        // 입력 칸 밖(글자 포함)을 누르면 키보드를 내린다. 글자들은 탭을 이 배경으로 넘긴다.
        .background { dismissKeyboardArea() }
      }
      .scrollBounceBehavior(.basedOnSize)
      .scrollDismissesKeyboard(.interactively)
      // 내용 아래 빈 곳
      .background { dismissKeyboardArea() }

      saveButton()
        .padding(.horizontal, 20)
        .padding(.bottom, 20)
    }
    .background(.white)
    .navigationBarBackButtonHidden()
    .alert(error: $error)
    .onAppear { isFocused = true }
  }

  // MARK: - private method

  private func dismissKeyboardArea() -> some View {
    Color.white
      .contentShape(Rectangle())
      .onTapGesture { isFocused = false }
  }

  private func inputField() -> some View {
    HStack(spacing: 8) {
      TextField("", text: $modelData.nickname)
        .fonts(.bodyMediumMedium)
        .foregroundStyle(Asset.Colors.neutral.color)
        .textInputAutocapitalization(.never)
        .autocorrectionDisabled()
        .submitLabel(.done)
        .focused($isFocused)
        .onSubmit(save)

      if !modelData.nickname.isEmpty {
        Button {
          modelData.nickname = ""
        } label: {
          Asset.Images.delete.image
            .resizable()
            .renderingMode(.template)
            .foregroundStyle(Asset.Colors.neutralSubtle.color)
            .frame(width: 22, height: 22)
        }
        .buttonStyle(.plain)
      }
    }
    .padding(.leading, 16)
    .padding(.trailing, 14)
    .frame(height: 46)
    .background(Asset.Colors.neutralWeak.color)
    .clipShape(RoundedRectangle(cornerRadius: 8))
    .overlay {
      // 오류가 있으면 입력 칸 테두리도 critical 로 바꿔 어디가 문제인지 보이게 한다.
      if modelData.inputError != nil {
        RoundedRectangle(cornerRadius: 8)
          .stroke(Asset.Colors.critical.color, lineWidth: 1)
      }
    }
  }

  /// 첫 줄은 규칙 안내, 오류가 있으면 그 자리에 critical 로 오류를 보여준다. 둘째 줄은 닉네임이 보이는 곳 안내.
  private func helperTexts() -> some View {
    VStack(alignment: .leading, spacing: 4) {
      Text(modelData.inputError?.message ?? NicknameEditCopy.rule)
        .foregroundStyle(modelData.inputError == nil ? Asset.Colors.neutralSubtler.color : Asset.Colors.critical.color)
      Text(NicknameEditCopy.usage)
        .foregroundStyle(Asset.Colors.neutralSubtler.color)
    }
    .fonts(.bodyMicroMedium)
  }

  private func noticeBox() -> some View {
    HStack(alignment: .top, spacing: 7) {
      Asset.Images.infoLine.image
        .resizable()
        .renderingMode(.template)
        .foregroundStyle(Asset.Colors.neutralSubtle.color)
        .frame(width: 16, height: 16)
        .padding(.top, 1)
      VStack(alignment: .leading, spacing: 4) {
        Text(L10n.crewMypageNicknameAuto)
        Text(L10n.crewMypageNicknameExample)
      }
      .fonts(.bodyMiniMedium)
      .foregroundStyle(Asset.Colors.neutralSubtler.color)
      Spacer(minLength: 0)
    }
    .padding(.vertical, 12)
    .padding(.leading, 17)
    .padding(.trailing, 16)
    .background(Asset.Colors.neutralLight.color)
    .clipShape(RoundedRectangle(cornerRadius: 8))
  }

  private func saveButton() -> some View {
    Button(action: save) {
      Text(L10n.crewMypageNicknameSave)
        .fonts(.bodyLargeBold)
        .foregroundStyle(modelData.canSave ? Asset.Colors.neutralWhite.color : Asset.Colors.neutralSubtle.color)
        .frame(maxWidth: .infinity)
        .frame(height: 56)
        .background(modelData.canSave ? Asset.Colors.primary.color : Asset.Colors.neutralWeak.color)
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
    .buttonStyle(.plain)
    .disabled(!modelData.canSave)
  }

  private func save() {
    guard modelData.canSave else { return }
    if modelData.isUnchanged {
      coordinator.pop()
      return
    }
    Task {
      do {
        guard try await modelData.save() != nil else { return }
        MercuryToast.shared.present(title: L10n.crewMypageNicknameSaved, toastType: .common)
        coordinator.pop()
      } catch {
        self.error = error.toMercuryError() ?? MercuryError(.unknown)
      }
    }
  }
}
