//
//  NicknameEditModelData.swift
//  MyPage
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain

@MainActor
@Observable
final class NicknameEditModelData {
  // MARK: - internal property
  var nickname: String {
    didSet {
      // 다시 입력하면 지난 저장의 오류는 맞지 않으니 지운다.
      if nickname != oldValue { inputError = nil }
    }
  }
  private(set) var inputError: NicknameInputErrorType?
  private(set) var isSaving = false

  /// 입력이 있고 저장 중이 아닐 때 (피그마: 지금 닉네임이 채워진 처음 상태에서도 활성).
  /// 형식은 누를 때 보고 안내한다 (입력 중 조합 글자로 오류가 깜빡이지 않게).
  var canSave: Bool {
    !isSaving && !trimmedNickname.isEmpty
  }

  /// 그대로 저장하면 서버에 보내지 않고 닫는다.
  var isUnchanged: Bool {
    trimmedNickname == originalNickname
  }

  // MARK: - private property
  private let originalNickname: String
  private let mypageUsecase: MyPageUsecasable

  private var trimmedNickname: String {
    nickname.trimmingCharacters(in: .whitespacesAndNewlines)
  }

  // MARK: - life cycle
  init(nickname: String, mypageUsecase: MyPageUsecasable) {
    self.nickname = nickname
    self.originalNickname = nickname
    self.mypageUsecase = mypageUsecase
  }

  // MARK: - internal method

  /// 저장. 바뀐 유저 정보를 돌려주고, 형식이나 중복으로 거절되면 입력 칸 아래에 안내하고 nil 을 돌려준다.
  /// 그 밖의 실패(네트워크 등)는 던져서 화면이 팝업으로 알린다.
  func save() async throws -> UserProfileInfo? {
    guard canSave else { return nil }
    let nickname = trimmedNickname
    guard NicknameRule.isValid(nickname) else {
      inputError = .format
      return nil
    }
    isSaving = true
    defer { isSaving = false }
    do {
      return try await mypageUsecase.changeNickname(nickname)
    } catch let error as CrewServerError {
      switch error.code {
      case .nicknameInvalid:
        inputError = .invalid
        return nil
      case .nicknameDuplicated:
        inputError = .duplicated
        return nil
      default:
        throw error.toMercuryError() ?? MercuryError(.unknown)
      }
    }
  }
}
