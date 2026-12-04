//
//  NicknameInputErrorType.swift
//  MyPage
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import UIComponent

/// 닉네임 입력 칸 아래에 critical 로 보여줄 오류
enum NicknameInputErrorType: Equatable {
  /// 앱에서 먼저 본 형식 오류 (2~12자, 한글, 영문, 숫자)
  case format
  /// 서버가 거절한 형식, 금칙어 (NICKNAME_INVALID)
  case invalid
  /// 다른 회원이 쓰는 닉네임 (NICKNAME_DUPLICATED)
  case duplicated

  /// 형식 오류는 규칙 안내 문구를 그대로 빨갛게 보여준다.
  var message: String {
    switch self {
    case .format: NicknameEditCopy.rule
    case .invalid: L10n.crewMypageNicknameErrorInvalid
    case .duplicated: L10n.crewMypageNicknameErrorDuplicated
    }
  }
}
