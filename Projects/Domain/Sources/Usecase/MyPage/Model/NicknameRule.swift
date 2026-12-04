//
//  NicknameRule.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 닉네임 형식 규칙 (D0-1, `PUT /v1/users/{userId}/nickname`).
/// 서버도 같은 규칙으로 검사하지만, 저장 버튼을 누르기 전에 막으려고 앱에서도 먼저 본다.
/// 금칙어와 중복은 서버만 안다 (NICKNAME_INVALID, NICKNAME_DUPLICATED).
public enum NicknameRule {
  public static let minLength = 2
  public static let maxLength = 12

  /// 한글(완성형), 영문, 숫자로 2~12자
  public static func isValid(_ nickname: String) -> Bool {
    guard (minLength...maxLength).contains(nickname.count) else { return false }
    return nickname.unicodeScalars.allSatisfy(isAllowed)
  }

  private static func isAllowed(_ scalar: Unicode.Scalar) -> Bool {
    switch scalar.value {
    case 0xAC00...0xD7A3: // 가~힣
      return true
    case 0x30...0x39, 0x41...0x5A, 0x61...0x7A: // 0-9, A-Z, a-z
      return true
    default:
      return false
    }
  }
}
