//
//  CrewNoticeWriteModelData.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain
import UIComponent

/// 크루장 공지 작성·수정 (E6-4). 1~500자, 앞뒤 공백은 지우고 보낸다. 등록하면 크루원 전원에게 알림이 간다.
// 비동기 메서드가 메인 스레드 밖에서 상태를 바꾸면 화면 갱신이 빠질 수 있어 메인 액터에 묶는다.
@MainActor
@Observable
final class CrewNoticeWriteModelData {
  // MARK: - internal property
  private(set) var content: String
  var isLoading = false
  var error: Error?

  static let maxLength = 500

  var isEditing: Bool {
    noticeID != nil
  }

  /// 공백만 있으면 등록할 수 없다. 고칠 때는 바뀐 내용이 있어야 한다.
  var canSubmit: Bool {
    guard let trimmed = content.trimmedOrNil, trimmed.count <= Self.maxLength, !isLoading else { return false }
    return trimmed != initialContent.trimmedOrNil
  }

  // MARK: - private property
  private let scheduleID: Int
  private let noticeID: Int?
  private let initialContent: String
  private let noticeUsecase: CrewNoticeUsecasable

  // MARK: - life cycle
  init(scheduleID: Int, noticeID: Int?, content: String?, noticeUsecase: CrewNoticeUsecasable) {
    self.scheduleID = scheduleID
    self.noticeID = noticeID
    self.initialContent = content ?? ""
    self.content = content ?? ""
    self.noticeUsecase = noticeUsecase
  }

  // MARK: - internal method

  /// 500자를 넘게 붙여 넣으면 자른다.
  func updateContent(_ text: String) {
    content = String(text.prefix(Self.maxLength))
  }

  /// 성공하면 true
  func submit() async -> Bool {
    guard canSubmit else { return false }
    isLoading = true
    defer { isLoading = false }
    do {
      if let noticeID {
        _ = try await noticeUsecase.updateNotice(scheduleId: scheduleID, noticeId: noticeID, content: content)
        MercuryToast.shared.present(title: L10n.crewNoticeWriteEditDone, toastType: .common)
      } else {
        _ = try await noticeUsecase.createNotice(scheduleId: scheduleID, content: content)
        MercuryToast.shared.present(title: L10n.crewNoticeWriteDone, toastType: .common)
      }
      return true
    } catch {
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
      return false
    }
  }
}
