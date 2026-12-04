//
//  MyPageSampleScenarioType.swift
//  MyPageSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 샘플앱 카탈로그 한 줄. rawValue 는 실행 인자 `-catalog <id>` 로 바로 열 때 쓴다 (maestro 스크린샷).
enum MyPageSampleScenarioType: String, CaseIterable, Identifiable {
  case member = "d0.member"
  case leader = "d0.leader"
  case pending = "d0.pending"
  case rejected = "d0.rejected"
  case deleted = "d0.deleted"
  case countFailure = "d0.failure"
  case nicknameEdit = "d01"

  var id: String { rawValue }

  var title: String {
    switch self {
    case .member: "D0 크루원 (크루장 미신청)"
    case .leader: "D0 크루장 (운영 중)"
    case .pending: "D0 크루장 심사 중"
    case .rejected: "D0 크루장 반려"
    case .deleted: "D0 크루장 등록 취소"
    case .countFailure: "D0 건수 조회 실패"
    case .nicknameEdit: "D0-1 닉네임 변경"
    }
  }

  var crewLeaderStatus: CrewLeaderStatusType? {
    switch self {
    case .member, .countFailure: nil
    case .leader, .nicknameEdit: .active
    case .pending: .pending
    case .rejected: .rejected
    case .deleted: .deleted
    }
  }

  /// 건수 조회가 실패해도 메뉴는 보이고 오른쪽 값만 비는지 본다.
  var failsCounts: Bool {
    self == .countFailure
  }
}
