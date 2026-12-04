//
//  CrewApplyModelData.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain

// 비동기 응답이 화면 상태를 메인 밖에서 동시에 바꾸지 않게 메인 액터에서 갱신한다.
@Observable
@MainActor
final class CrewApplyModelData {
  // MARK: - internal property
  let schedule: CrewSchedule
  var participantCount = 1
  var isApplying = false
  var error: Error?

  /// 인원은 1명부터 남은 자리까지. 남은 자리는 상세에 들어오거나 새로고침할 때 받은 값이다.
  var maxCount: Int {
    max(schedule.remainingSeats, 1)
  }

  /// 참가비 = 1인 참가비 × 인원. 포인트는 결제 화면에서 뺀다.
  var totalFee: Int {
    schedule.cost * participantCount
  }

  // MARK: - private property
  private let crewMatchUsecase: CrewMatchUsecasable

  // MARK: - life cycle
  init(schedule: CrewSchedule, crewMatchUsecase: CrewMatchUsecasable) {
    self.schedule = schedule
    self.crewMatchUsecase = crewMatchUsecase
  }

  // MARK: - internal method

  func increase() {
    participantCount = min(participantCount + 1, maxCount)
  }

  func decrease() {
    participantCount = max(participantCount - 1, 1)
  }

  /// 참가 신청. 서버가 남은 자리, 모집 상태, 차단 여부를 다시 확인한다.
  /// - Returns: 신청 결과. 실패하면 nil 이고, 안내가 필요한 거절이면 rejection 에, 그 밖의 오류는 error 에 담긴다.
  func apply() async -> CrewApplyResultType? {
    guard !isApplying else { return nil }
    isApplying = true
    defer { isApplying = false }
    do {
      let application = try await crewMatchUsecase.applyMatch(scheduleId: schedule.id, participantCount: participantCount)
      return .applied(application)
    } catch {
      if let rejection = CrewApplyRejectionType(error: error) {
        return .rejected(rejection)
      }
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
      return nil
    }
  }
}
