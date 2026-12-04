//
//  ContnetView.swift
//  AppleSignInSampleApp
//
//  Created by 송하민 on 9/16/24.
//

import Foundation
import SwiftUI

import Domain
import Onboard

/// 휴면, 정지 계정 로그인 팝업(C12)을 서버 없이 띄운다.
/// 실행 인자 `-popup dormant | suspendedMember | suspendedLeader | suspendedReason` 를 주면 바로 띄운다 (maestro 스크린샷).
struct ContentView: View {
  var body: some View {
    List {
      Button("C12 휴면") { present("dormant") }
      Button("C12 정지 (크루원, 참가 1건 취소)") { present("suspendedMember") }
      Button("C12 정지 (크루장, 크루 2건 취소)") { present("suspendedLeader") }
      Button("C12 정지 (사유 낱말, 취소 없음)") { present("suspendedReason") }
    }
    .task {
      guard let popup = UserDefaults.standard.string(forKey: "popup") else { return }
      present(popup)
    }
  }

  private func present(_ id: String) {
    switch id {
    case "dormant":
      AccountStatusAlert.presentDormant(onRelease: { }, onCancel: { })
    case "suspendedMember":
      presentSuspended(UserSuspension(reason: nil, suspendedAt: nil, cancelledScheduleCount: 0, cancelledMatchCount: 1))
    case "suspendedLeader":
      presentSuspended(UserSuspension(reason: nil, suspendedAt: nil, cancelledScheduleCount: 2, cancelledMatchCount: 0))
    case "suspendedReason":
      presentSuspended(UserSuspension(reason: "욕설과 비하", suspendedAt: nil, cancelledScheduleCount: 0, cancelledMatchCount: 0))
    default:
      break
    }
  }

  private func presentSuspended(_ suspension: UserSuspension) {
    AccountStatusAlert.presentSuspended(suspension, onInquiry: { }, onLogout: { })
  }
}
