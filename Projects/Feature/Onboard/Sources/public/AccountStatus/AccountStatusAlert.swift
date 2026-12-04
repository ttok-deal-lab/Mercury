//
//  AccountStatusAlert.swift
//  Onboard
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain
import UIComponent

/// 휴면, 정지 계정으로 로그인했을 때의 팝업 (C12)
public enum AccountStatusAlert {
  /// 휴면: [취소] [휴면 해제]
  public static func presentDormant(onRelease: @escaping () -> Void, onCancel: @escaping () -> Void = { }) {
    MercuryAlert.shared.present(
      type: .cancallable(
        information: AlertCancellableInformation(
          title: L10n.crewAccountDormantTitle,
          description: L10n.crewAccountDormantMessage,
          confirmButtonTitle: L10n.crewAccountDormantRelease,
          cancelButtonTitle: L10n.commonCancel,
          onConfirm: onRelease,
          onCancel: onCancel
        )
      )
    )
  }

  /// 정지: 사유, 취소된 크루 건수, [로그아웃] [1:1 문의]
  public static func presentSuspended(
    _ suspension: UserSuspension,
    onInquiry: @escaping () -> Void,
    onLogout: @escaping () -> Void
  ) {
    MercuryAlert.shared.present(
      type: .cancallable(
        information: AlertCancellableInformation(
          title: L10n.crewAccountSuspendedTitle,
          description: suspendedMessage(suspension),
          confirmButtonTitle: L10n.settingChat,
          cancelButtonTitle: L10n.settingLogout,
          onConfirm: onInquiry,
          onCancel: onLogout
        )
      )
    )
  }

  /// 사유 한 줄 + 크루장이면 '운영 중이던 크루 n건이 취소됐어요.' 와 환불 안내, 크루원이면 '참가 중이던 크루 n건이 취소됐어요.' 와 1:1 문의 안내
  static func suspendedMessage(_ suspension: UserSuspension) -> String {
    var lines = [reasonLine(suspension.reason)]
    if suspension.cancelledScheduleCount > 0 {
      lines.append(L10n.crewAccountSuspendedLeader("\(suspension.cancelledScheduleCount)"))
      lines.append(L10n.crewAccountSuspendedLeaderRefund)
    }
    if suspension.cancelledMatchCount > 0 {
      lines.append(L10n.crewAccountSuspendedMember("\(suspension.cancelledMatchCount)"))
      lines.append(L10n.crewAccountSuspendedMemberRefund)
    }
    return lines.joined(separator: "\n")
  }

  /// 사유가 없으면 '운영정책 위반으로 이용이 정지됐어요.', 문장으로 오면 그대로, 낱말로 오면 '{사유}(으)로 이용이 정지됐어요.'
  private static func reasonLine(_ reason: String?) -> String {
    guard let reason = reason?.trimmingCharacters(in: .whitespacesAndNewlines), !reason.isEmpty else {
      return L10n.crewAccountSuspendedReasonDefault
    }
    if reason.hasSuffix(".") || reason.hasSuffix("요") {
      return reason
    }
    return L10n.crewAccountSuspendedReason(reason + directionParticle(after: reason))
  }

  /// 받침이 있으면 '으로', 없거나 ㄹ 받침이면 '로'
  private static func directionParticle(after word: String) -> String {
    guard let last = word.unicodeScalars.last, (0xAC00...0xD7A3).contains(last.value) else { return "로" }
    let finalConsonant = (last.value - 0xAC00) % 28
    return finalConsonant == 0 || finalConsonant == 8 ? "로" : "으로"
  }
}
