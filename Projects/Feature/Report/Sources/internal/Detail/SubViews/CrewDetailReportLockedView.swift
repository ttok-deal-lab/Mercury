//
//  CrewDetailReportLockedView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import UIComponent

/// 잠긴 크루원만 공개 보고서 안내.
/// 참가했지만 내 보고서를 내지 않은 크루원은 내면 볼 수 있다고 크게 알리고 (C5),
/// 참가하지 않은 사람에게는 이 크루 크루원만 볼 수 있다고 한 줄로 알린다 (B1-8).
struct CrewDetailReportLockedView: View {

  let lockedCount: Int
  /// 참가한 크루원 (내 보고서를 내면 열린다)
  let isMember: Bool

  var body: some View {
    if isMember {
      memberNotice()
    } else {
      guestNotice()
    }
  }

  // MARK: - private method

  private func memberNotice() -> some View {
    VStack(spacing: .zero) {
      lockIcon()
        .padding(.bottom, 14)

      Text(L10n.crewDetailReportLockedTitle)
        .fonts(.bodyMediumBold)
        .foregroundStyle(Asset.Colors.neutral.color)
        .padding(.bottom, 4)

      Text(L10n.crewDetailReportLockedDesc("\(lockedCount)"))
        .fonts(.bodyMiniRegular)
        .foregroundStyle(Asset.Colors.neutralSubtler.color)
    }
    .multilineTextAlignment(.center)
    .frame(maxWidth: .infinity)
    .padding(.top, 24)
    .padding(.bottom, 18)
    .background(Asset.Colors.neutralLight.color)
    .clipShape(RoundedRectangle(cornerRadius: 12))
  }

  private func guestNotice() -> some View {
    HStack(alignment: .top, spacing: 10) {
      lockIcon()
        .frame(height: 18)

      Text(L10n.crewDetailReportLockedGuest("\(lockedCount)"))
        .fonts(.bodyMiniRegular)
        .foregroundStyle(Asset.Colors.neutralSubtler.color)
        .fixedSize(horizontal: false, vertical: true)

      Spacer(minLength: 0)
    }
    .padding(.horizontal, 16)
    .padding(.vertical, 12)
    .background(Asset.Colors.neutralLight.color)
    .clipShape(RoundedRectangle(cornerRadius: 12))
  }

  /// 와이어프레임의 선 자물쇠와 같은 시스템 심볼
  private func lockIcon() -> some View {
    Image(systemName: "lock")
      .font(.system(size: 13, weight: .regular))
      .foregroundStyle(Asset.Colors.neutralSubtler.color)
  }
}
