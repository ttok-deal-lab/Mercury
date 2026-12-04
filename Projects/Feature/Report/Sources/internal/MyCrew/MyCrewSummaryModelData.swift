//
//  MyCrewSummaryModelData.swift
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
final class MyCrewSummaryModelData {
  // MARK: - internal property
  /// 진행 중 (결제 대기 + 참가 확정) 건수
  var inProgressCount = 0
  /// 맨 앞에 보여줄 참가 한 건
  var firstItem: MyCrewCardItem?
  var isLoading = false
  var error: Error?

  // MARK: - private property
  private let crewMatchUsecase: CrewMatchUsecasable

  // MARK: - life cycle
  init(crewMatchUsecase: CrewMatchUsecasable) {
    self.crewMatchUsecase = crewMatchUsecase
  }

  // MARK: - internal method

  /// 탭 첫 화면 위쪽이라 실패해도 팝업 없이 섹션만 숨긴다. 로그인 전 등에는 401 로 실패한다.
  func load() async {
    guard let summary = try? await crewMatchUsecase.fetchMatchSummary() else { return }
    inProgressCount = summary.inProgressCount
    firstItem = summary.inProgressCount > 0 ? summary.first.map(MyCrewCardItem.init) : nil
  }

  /// 결제 대기 신청을 취소한다 (C4-2).
  func cancelApply(_ item: MyCrewCardItem) async -> CrewCancelJoinEventType? {
    isLoading = true
    defer { isLoading = false }
    do {
      _ = try await crewMatchUsecase.cancelMatch(matchId: item.match.id, reason: nil, note: nil)
      return .cancelled
    } catch let serverError as CrewServerError where serverError.code == .crewMatchNotCancellable {
      return .notCancellable
    } catch {
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
      return nil
    }
  }
}
