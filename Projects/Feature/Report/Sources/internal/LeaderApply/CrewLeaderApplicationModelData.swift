//
//  CrewLeaderApplicationModelData.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain

/// 크루장 신청 내용 (D2-1, 심사 중 읽기 전용)
// 비동기 메서드가 메인 스레드 밖에서 상태를 바꾸면 화면 갱신이 빠질 수 있어 메인 액터에 묶는다.
@MainActor
@Observable
final class CrewLeaderApplicationModelData {
  var info: CrewLeaderInfo?
  var isLoading = false
  var error: Error?

  private let crewLeaderUsecase: CrewLeaderUsecasable

  init(crewLeaderUsecase: CrewLeaderUsecasable) {
    self.crewLeaderUsecase = crewLeaderUsecase
  }

  func onAppear() async {
    isLoading = info == nil
    defer { isLoading = false }
    do {
      info = try await crewLeaderUsecase.fetchMyCrewLeaderInfo()
    } catch {
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
    }
  }
}
