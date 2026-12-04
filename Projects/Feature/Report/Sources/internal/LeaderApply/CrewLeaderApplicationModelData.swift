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
