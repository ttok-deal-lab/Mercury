//
//  CrewReviewFormModelData.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain
import UIComponent

/// 임장 리뷰 작성(C9), 수정(C9-1)
// 비동기 메서드가 메인 스레드 밖에서 상태를 바꾸면 화면 갱신이 빠질 수 있어 메인 액터에 묶는다.
@MainActor
@Observable
final class CrewReviewFormModelData {
  // MARK: - internal property
  static let contentLimit = 500
  static let ratingStep = 0.5

  let scheduleID: Int
  let mode: CrewReviewFormModeType
  /// 위쪽 크루 정보 (제목, 크루장, 임장일)
  private(set) var schedule: CrewSchedule?
  /// 0 이면 아직 고르지 않음. 0.5~5.0, 0.5 단위
  var rating: Double = 0
  var content = ""
  var visibility: CrewReviewVisibilityType = .public
  /// 수정할 때 처음 채운 리뷰
  private(set) var original: CrewReview?
  private(set) var isSubmitting = false
  var isLoading = false
  var error: Error?

  /// 신고로 숨겨진 리뷰는 고칠 수 없다.
  var isHidden: Bool {
    original?.visibility == .blocked
  }

  var canSubmit: Bool {
    guard !isSubmitting, !isHidden, rating >= Self.ratingStep, let trimmed = content.trimmedOrNil else { return false }
    guard trimmed.count <= Self.contentLimit else { return false }
    guard let original else { return !mode.isEditing }
    // 고친 것이 없으면 저장할 필요가 없다.
    return rating != original.rating || trimmed != original.content || visibility != original.visibility
  }

  var buttonTitle: String {
    mode.isEditing ? L10n.crewReviewFormSave : L10n.crewReviewFormSubmit
  }

  // MARK: - private property
  private let crewScheduleUsecase: CrewScheduleUsecasable
  private let reviewUsecase: CrewReviewUsecasable

  // MARK: - life cycle
  init(
    scheduleID: Int,
    mode: CrewReviewFormModeType,
    crewScheduleUsecase: CrewScheduleUsecasable,
    reviewUsecase: CrewReviewUsecasable
  ) {
    self.scheduleID = scheduleID
    self.mode = mode
    self.crewScheduleUsecase = crewScheduleUsecase
    self.reviewUsecase = reviewUsecase
  }

  // MARK: - internal method

  /// 크루 정보를 받고, 수정이면 쓴 별점, 내용, 공개 범위를 채운다.
  func onAppear() async {
    guard schedule == nil else { return }
    isLoading = true
    defer { isLoading = false }
    do {
      async let schedule = crewScheduleUsecase.fetchSchedule(id: scheduleID)
      if case .edit(let reviewID) = mode {
        let review = try await reviewUsecase.fetchMyReview(id: reviewID)
        original = review
        rating = review.rating
        content = review.content
        visibility = review.visibility == .private ? .private : .public
      }
      self.schedule = try await schedule
    } catch {
      guard !Self.isCancellation(error) else { return }
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
    }
  }

  /// 0.5 단위로 맞춘다. 0.5 보다 작게 고를 수는 없다.
  func setRating(_ value: Double) {
    let stepped = (value / Self.ratingStep).rounded(.up) * Self.ratingStep
    rating = min(max(stepped, Self.ratingStep), Double(CrewStarRatingView.maxRating))
  }

  /// 500자를 넘는 입력(붙여넣기 포함)은 잘라낸다.
  func limitContent() {
    guard content.count > Self.contentLimit else { return }
    content = String(content.prefix(Self.contentLimit))
  }

  /// 리뷰를 보낸다. 화면을 닫아도 되면 true
  func submit() async -> Bool {
    guard canSubmit, let trimmed = content.trimmedOrNil else { return false }
    isSubmitting = true
    defer { isSubmitting = false }
    do {
      switch mode {
      case .write(let matchID):
        _ = try await reviewUsecase.createReview(matchId: matchID, rating: rating, content: trimmed, visibility: visibility)
        MercuryToast.shared.present(title: L10n.crewReviewFormDone, toastType: .common)
      case .edit(let reviewID):
        _ = try await reviewUsecase.updateReview(id: reviewID, rating: rating, content: trimmed, visibility: visibility)
        MercuryToast.shared.present(title: L10n.crewReviewFormSaved, toastType: .common)
      }
      return true
    } catch let serverError as CrewServerError where mode.isEditing && serverError.statusCode == 403 {
      // 화면을 연 사이 신고로 숨겨졌으면 고칠 수 없다고 알린다.
      if let original {
        self.original = Self.hiding(original)
      }
      return false
    } catch {
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
      return false
    }
  }

  // MARK: - private method

  private static func hiding(_ review: CrewReview) -> CrewReview {
    CrewReview(
      id: review.id,
      crewMatchId: review.crewMatchId,
      crewLeaderUserId: review.crewLeaderUserId,
      userId: review.userId,
      nickname: review.nickname,
      rating: review.rating,
      content: review.content,
      leaderReply: review.leaderReply,
      repliedAt: review.repliedAt,
      visibility: .blocked,
      createdAt: review.createdAt,
      updatedAt: review.updatedAt
    )
  }

  private static func isCancellation(_ error: Error) -> Bool {
    if error is CancellationError { return true }
    if let urlError = error as? URLError, urlError.code == .cancelled { return true }
    return false
  }
}
