//
//  SampleCrewReviewUsecase.swift
//  ReportSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 리뷰 샘플. 크루장이 받은 리뷰(B2-2)와 내가 쓴 리뷰(C9, C9-1)를 메모리에 두어 답글, 작성, 수정이 바로 보인다.
final class SampleCrewReviewUsecase: CrewReviewUsecasable, @unchecked Sendable {
  static let shared = SampleCrewReviewUsecase()

  private let pageSize = 10
  /// 크루장별 받은 리뷰 (최신순)
  private var leaderReviews: [Int: [CrewReview]] = [:]
  /// 내가 쓴 리뷰. C9-1 수정 샘플(7412)과 신고로 숨겨진 리뷰 샘플(7413)로 시작한다.
  private var myReviews: [CrewReview] = [
    CrewReview(
      id: 8_412,
      crewMatchId: SampleCrewCompletedFixture.reviewedMatchID,
      crewLeaderUserId: SampleCrewFixture.sillimRunner.crewLeaderUserId,
      userId: SampleSignInInformation.myUserID,
      nickname: SampleSignInInformation.myNickname,
      rating: 4.0,
      content: "재개발 구역 이야기를 자세히 들을 수 있어 좋았어요. 빌라는 둘러볼 시간이 조금 부족했어요.",
      leaderReply: nil,
      repliedAt: nil,
      visibility: .public,
      createdAt: SampleCrewDate.kst("2026-09-28 20:00"),
      updatedAt: SampleCrewDate.kst("2026-09-28 20:00")
    ),
    CrewReview(
      id: 8_413,
      crewMatchId: SampleCrewCompletedFixture.hiddenReviewMatchID,
      crewLeaderUserId: SampleCrewFixture.bongcheonKing.crewLeaderUserId,
      userId: SampleSignInInformation.myUserID,
      nickname: SampleSignInInformation.myNickname,
      rating: 1.0,
      content: "신고로 숨겨진 리뷰예요.",
      leaderReply: nil,
      repliedAt: nil,
      visibility: .blocked,
      createdAt: SampleCrewDate.kst("2026-10-12 20:00"),
      updatedAt: SampleCrewDate.kst("2026-10-12 20:00")
    )
  ]
  private var nextReviewID = 8_500

  /// 크루 상세 샘플이 '리뷰 작성' 과 '리뷰 수정' 을 가를 때 쓴다.
  func myReview(matchID: Int) -> CrewReview? {
    myReviews.first { $0.crewMatchId == matchID }
  }

  /// 공개 리뷰만, 내가 차단한 사람의 리뷰는 빼고 돌려준다.
  func fetchReviews(leaderUserId: Int, cursor: Int?) async throws -> CrewCursorPage<CrewReview> {
    try await Task.sleep(for: .milliseconds(200))
    let leaderID = SampleCrewLeaderUsecase.sampleLeaderID(leaderUserId)
    let blockedIDs = SampleCrewCommunityUsecase.shared.blockedUserIDs
    let visible = reviews(leaderID: leaderID).filter { $0.visibility == .public && !blockedIDs.contains($0.userId) }
    let offset = cursor ?? 0
    let page = Array(visible.dropFirst(offset).prefix(pageSize))
    let nextOffset = offset + page.count
    return CrewCursorPage(
      items: page,
      hasNext: nextOffset < visible.count,
      cursor: nextOffset < visible.count ? nextOffset : nil,
      totalCount: cursor == nil ? visible.count : nil
    )
  }

  func fetchMyReview(id: Int) async throws -> CrewReview {
    try await Task.sleep(for: .milliseconds(200))
    guard let review = myReviews.first(where: { $0.id == id }) else {
      throw CrewServerError(code: .unknown, statusCode: 404)
    }
    return review
  }

  /// 참가 하나에 리뷰 하나 (이미 썼으면 409)
  func createReview(matchId: Int, rating: Double, content: String, visibility: CrewReviewVisibilityType) async throws -> CrewReview {
    try await Task.sleep(for: .milliseconds(300))
    guard myReview(matchID: matchId) == nil else {
      throw CrewServerError(code: .unknown, statusCode: 409)
    }
    nextReviewID += 1
    let review = CrewReview(
      id: nextReviewID,
      crewMatchId: matchId,
      crewLeaderUserId: SampleCrewFixture.bongcheonKing.crewLeaderUserId,
      userId: SampleSignInInformation.myUserID,
      nickname: SampleSignInInformation.myNickname,
      rating: rating,
      content: content,
      leaderReply: nil,
      repliedAt: nil,
      visibility: visibility,
      createdAt: Date(),
      updatedAt: Date()
    )
    myReviews.append(review)
    return review
  }

  /// 신고로 숨겨진 리뷰는 고칠 수 없다 (403)
  func updateReview(id: Int, rating: Double, content: String, visibility: CrewReviewVisibilityType) async throws -> CrewReview {
    try await Task.sleep(for: .milliseconds(300))
    guard let index = myReviews.firstIndex(where: { $0.id == id }) else {
      throw CrewServerError(code: .unknown, statusCode: 404)
    }
    guard myReviews[index].visibility != .blocked else {
      throw CrewServerError(code: .unknown, statusCode: 403)
    }
    let updated = Self.copy(myReviews[index], rating: rating, content: content, visibility: visibility)
    myReviews[index] = updated
    return updated
  }

  /// 리뷰 하나에 답글은 한 번 (이미 있으면 409)
  func replyToReview(id: Int, content: String) async throws -> CrewReview {
    try await Task.sleep(for: .milliseconds(300))
    for (leaderID, list) in leaderReviews {
      guard let index = list.firstIndex(where: { $0.id == id }) else { continue }
      let review = list[index]
      guard review.leaderReply == nil else {
        throw CrewServerError(code: .unknown, statusCode: 409)
      }
      let replied = Self.copy(review, leaderReply: content, repliedAt: Date())
      leaderReviews[leaderID]?[index] = replied
      return replied
    }
    throw CrewServerError(code: .unknown, statusCode: 404)
  }

  // MARK: - private method

  private func reviews(leaderID: Int) -> [CrewReview] {
    if let reviews = leaderReviews[leaderID] {
      return reviews
    }
    let seeded = Self.seed(leaderID: leaderID)
    leaderReviews[leaderID] = seeded
    return seeded
  }

  /// 봉천임장왕은 와이어프레임 B2-2 의 두 리뷰로 시작해 '리뷰 12' 개를 채운다. 그 밖의 크루장은 리뷰가 없다.
  private static func seed(leaderID: Int) -> [CrewReview] {
    guard leaderID == SampleCrewFixture.bongcheonKing.crewLeaderUserId else { return [] }
    let rows: [(userID: Int, nickname: String, rating: Double, content: String, date: String, reply: String?)] = [
      (32, "흑석러버", 4.5, "물건별 시세를 현장에서 바로 정리해 주셔서 좋았어요.", "2026-10-14 18:00", nil),
      (34, "신림러", 5.0, "체크리스트 덕분에 처음인데도 편하게 둘러봤어요.", "2026-10-12 18:00", "와주셔서 고마워요. 다음 크루에서도 봬요."),
      (51, "사당동주민", 4.0, "동선이 짧아서 세 곳을 여유 있게 봤어요.", "2026-10-02 18:00", nil),
      (52, "경매공부중", 5.0, "입찰가 잡는 법을 처음으로 이해했어요.", "2026-09-28 18:00", "도움이 됐다니 다행이에요."),
      (53, "상도러", 4.5, "질문에 하나하나 답해 주셔서 좋았어요.", "2026-09-21 18:00", nil),
      (54, "낙성대러", 5.0, "단지 내부까지 꼼꼼히 봐서 만족해요.", "2026-09-14 18:00", nil),
      (55, "서울대입구", 4.0, "시간이 조금 빠듯했지만 알찼어요.", "2026-09-07 18:00", "다음에는 시간을 넉넉히 잡을게요."),
      (56, "신대방러", 5.0, "보고서 정리가 정말 깔끔했어요.", "2026-08-31 18:00", nil),
      (57, "노량진수험생", 4.5, "주변 상권 설명이 특히 유익했어요.", "2026-08-24 18:00", nil),
      (58, "흑석동주민", 5.0, "초보도 따라가기 쉬웠어요.", "2026-08-17 18:00", nil),
      (59, "대방동러", 4.5, "다음 크루도 꼭 신청할게요.", "2026-08-10 18:00", nil),
      (60, "보라매러", 5.0, "현장 분위기를 직접 볼 수 있어 좋았어요.", "2026-08-03 18:00", nil)
    ]
    return rows.enumerated().map { index, row in
      let date = SampleCrewDate.kst(row.date)
      return CrewReview(
        id: 8_000 + index,
        crewMatchId: 9_000 + index,
        crewLeaderUserId: leaderID,
        userId: row.userID,
        nickname: row.nickname,
        rating: row.rating,
        content: row.content,
        leaderReply: row.reply,
        repliedAt: row.reply == nil ? nil : date.addingTimeInterval(3_600),
        visibility: .public,
        createdAt: date,
        updatedAt: date
      )
    }
  }

  private static func copy(
    _ review: CrewReview,
    rating: Double? = nil,
    content: String? = nil,
    visibility: CrewReviewVisibilityType? = nil,
    leaderReply: String? = nil,
    repliedAt: Date? = nil
  ) -> CrewReview {
    CrewReview(
      id: review.id,
      crewMatchId: review.crewMatchId,
      crewLeaderUserId: review.crewLeaderUserId,
      userId: review.userId,
      nickname: review.nickname,
      rating: rating ?? review.rating,
      content: content ?? review.content,
      leaderReply: leaderReply ?? review.leaderReply,
      repliedAt: repliedAt ?? review.repliedAt,
      visibility: visibility ?? review.visibility,
      createdAt: review.createdAt,
      updatedAt: Date()
    )
  }
}
