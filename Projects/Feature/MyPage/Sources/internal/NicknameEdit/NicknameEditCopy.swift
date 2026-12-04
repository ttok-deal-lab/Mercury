//
//  NicknameEditCopy.swift
//  MyPage
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import UIComponent

/// 쉼표가 든 안내 문구. 문자열 시트 값에 쉼표를 넣을 수 없어 쉼표에서 키를 나누고 여기서 잇는다.
enum NicknameEditCopy {
  /// 한글, 영문, 숫자로 2~12자까지 입력할 수 있어요.
  static var rule: String {
    [
      L10n.crewMypageNicknameRuleHangul,
      L10n.crewMypageNicknameRuleEnglish,
      L10n.crewMypageNicknameRuleLength
    ].joined(separator: ", ")
  }

  /// 입력한 닉네임은 댓글, 리뷰, 크루원 목록에 표시돼요.
  static var usage: String {
    [
      L10n.crewMypageNicknameUsageComment,
      L10n.crewMypageNicknameUsageReview,
      L10n.crewMypageNicknameUsageMember
    ].joined(separator: ", ")
  }
}
