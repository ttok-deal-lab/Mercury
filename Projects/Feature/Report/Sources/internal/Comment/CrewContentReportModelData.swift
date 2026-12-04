//
//  CrewContentReportModelData.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain
import UIComponent

/// 신고하기 (B1-4, B1-4-1)
// 비동기 메서드가 메인 스레드 밖에서 상태를 바꾸면 화면 갱신이 빠질 수 있어 메인 액터에 묶는다.
@MainActor
@Observable
final class CrewContentReportModelData {
  // MARK: - internal property
  static let noteLimit = 200

  let target: CrewContentReportTarget
  var selectedReason: CrewContentReportReasonType?
  /// 기타 사유 내용 (최대 200자)
  var note = ""
  private(set) var isSubmitting = false
  var error: Error?

  var isEtcSelected: Bool {
    selectedReason == .etc
  }

  /// 사유를 골라야 하고, 기타는 내용을 써야 신고할 수 있다.
  var canSubmit: Bool {
    guard let selectedReason, !isSubmitting else { return false }
    return selectedReason != .etc || note.trimmedOrNil != nil
  }

  // MARK: - private property
  private let communityUsecase: CrewCommunityUsecasable

  // MARK: - life cycle
  init(target: CrewContentReportTarget, communityUsecase: CrewCommunityUsecasable) {
    self.target = target
    self.communityUsecase = communityUsecase
  }

  // MARK: - internal method

  func select(_ reason: CrewContentReportReasonType) {
    selectedReason = reason
  }

  /// 200자를 넘는 입력(붙여넣기 포함)은 잘라낸다.
  func limitNote() {
    guard note.count > Self.noteLimit else { return }
    note = String(note.prefix(Self.noteLimit))
  }

  /// 신고를 보낸다. 시트를 닫아도 되면 true (접수, 중복 신고 안내)
  func submit() async -> Bool {
    guard canSubmit, let selectedReason else { return false }
    isSubmitting = true
    defer { isSubmitting = false }
    do {
      try await communityUsecase.reportContent(
        targetType: target.type,
        targetId: target.targetID,
        reason: selectedReason,
        note: selectedReason == .etc ? note.trimmedOrNil : nil
      )
      MercuryToast.shared.present(title: L10n.crewContentReportDone, toastType: .common)
      return true
    } catch let error as CrewServerError where error.code == .contentReportDuplicated {
      // 같은 대상은 한 번만 신고할 수 있다. 이미 접수된 신고라 시트를 닫고 알려만 준다.
      MercuryToast.shared.present(title: L10n.crewContentReportDuplicated, toastType: .common)
      return true
    } catch {
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
      return false
    }
  }
}
