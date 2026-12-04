//
//  SampleCrewCommentUsecase.swift
//  ReportSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 댓글 샘플. 크루마다 메모리에 두어 쓰기, 고치기, 지우기, 차단 숨김이 화면에 바로 보인다.
/// 봉천동 크루(상세 B1 계열)는 와이어프레임 B1-3, 크루장 화면(E6-7)과 같은 댓글로 시작한다.
final class SampleCrewCommentUsecase: CrewCommentUsecasable, @unchecked Sendable {
  static let shared = SampleCrewCommentUsecase()

  private struct Author {
    let userID: Int
    let nickname: String
    let type: CrewUserType
  }

  /// 크루별 댓글 (최신순, 답글은 부모 안에 작성순)
  private var store: [Int: [CrewComment]] = [:]
  private var nextID = 5_000
  private let pageSize = 10

  private static let leader = Author(userID: SampleCrewFixture.bongcheonKing.crewLeaderUserId, nickname: "봉천임장왕", type: .crewLeader)
  private static let slug = Author(userID: 31, nickname: "민달팽이", type: .generalUser)
  private static let heukseok = Author(userID: 32, nickname: "흑석러버", type: .crewMember)
  private static let gwanak = Author(userID: 33, nickname: "관악새내기", type: .generalUser)
  private static let sillim = Author(userID: 34, nickname: "신림러", type: .crewMember)
  private static let me = Author(userID: SampleSignInInformation.myUserID, nickname: SampleSignInInformation.myNickname, type: .generalUser)

  /// 와이어프레임 B1 계열 크루 (모집중, 참가 확정, 차단, 크루장)
  private static let bongcheonIDs: Set<Int> = [
    102,
    SampleCrewDetailFixture.confirmedID,
    SampleCrewDetailFixture.blockedID,
    SampleCrewDetailFixture.myCrewID
  ]

  /// 차단한 사용자(B1-7) 샘플이 이름을 찾을 때 쓴다.
  func nickname(userID: Int) -> String? {
    let authors = [Self.leader, Self.slug, Self.heukseok, Self.gwanak, Self.sillim, Self.me] + Self.fillerAuthors
    return authors.first { $0.userID == userID }?.nickname
  }

  func fetchComments(scheduleId: Int, cursor: Int?) async throws -> CrewCursorPage<CrewComment> {
    try await Task.sleep(for: .milliseconds(200))
    // 서버처럼 내가 차단한 사람의 댓글과 그 답글을 뺀다.
    let blockedIDs = SampleCrewCommunityUsecase.shared.blockedUserIDs
    let visible = comments(scheduleID: scheduleId)
      .filter { !blockedIDs.contains($0.userId) }
      .map { $0.replacingReplies($0.replies.filter { !blockedIDs.contains($0.userId) }) }
    let offset = cursor ?? 0
    let page = Array(visible.dropFirst(offset).prefix(pageSize))
    let nextOffset = offset + page.count
    return CrewCursorPage(
      items: page,
      hasNext: nextOffset < visible.count,
      cursor: nextOffset < visible.count ? nextOffset : nil,
      totalCount: cursor == nil ? visible.reduce(0) { $0 + 1 + $1.replies.count } : nil
    )
  }

  func createComment(scheduleId: Int, content: String, parentCommentId: Int?) async throws -> CrewComment {
    try await Task.sleep(for: .milliseconds(300))
    let viewer = SampleCrewDetailFixture.schedule(id: scheduleId)?.viewer
    if viewer?.isBlockedByLeader == true {
      throw CrewServerError(code: .crewBlocked, statusCode: 403)
    }
    let isLeader = viewer?.role == .leader
    if parentCommentId != nil, !isLeader {
      throw CrewServerError(code: .unknown, statusCode: 403)
    }
    let author = isLeader ? Self.leader : Author(
      userID: Self.me.userID,
      nickname: Self.me.nickname,
      type: viewer?.match?.status == .confirmed ? .crewMember : .generalUser
    )
    let comment = makeComment(author, content, scheduleID: scheduleId, parentID: parentCommentId, at: Date())
    var list = comments(scheduleID: scheduleId)
    if let parentCommentId, let index = list.firstIndex(where: { $0.id == parentCommentId }) {
      list[index] = list[index].replacingReplies(list[index].replies + [comment])
    } else {
      list.insert(comment, at: 0)
    }
    store[scheduleId] = list
    return comment
  }

  func updateComment(scheduleId: Int, commentId: Int, content: String) async throws -> CrewComment {
    try await Task.sleep(for: .milliseconds(300))
    var edited: CrewComment?
    store[scheduleId] = comments(scheduleID: scheduleId).map { comment in
      if comment.id == commentId {
        let updated = Self.editing(comment, content: content)
        edited = updated
        return updated
      }
      let replies = comment.replies.map { reply -> CrewComment in
        guard reply.id == commentId else { return reply }
        let updated = Self.editing(reply, content: content)
        edited = updated
        return updated
      }
      return comment.replacingReplies(replies)
    }
    guard let edited else { throw CrewServerError(code: .unknown, statusCode: 404) }
    return edited
  }

  func deleteComment(scheduleId: Int, commentId: Int) async throws {
    try await Task.sleep(for: .milliseconds(300))
    store[scheduleId] = comments(scheduleID: scheduleId)
      .filter { $0.id != commentId }
      .map { $0.replacingReplies($0.replies.filter { $0.id != commentId }) }
  }

  // MARK: - private method

  private func comments(scheduleID: Int) -> [CrewComment] {
    if let comments = store[scheduleID] {
      return comments
    }
    let seeded = seed(scheduleID: scheduleID)
    store[scheduleID] = seeded
    return seeded
  }

  /// 봉천동 크루는 와이어프레임 순서로, 크루장 화면은 E6-7 순서로 채운다. 그 밖의 크루는 댓글이 없다.
  private func seed(scheduleID: Int) -> [CrewComment] {
    guard Self.bongcheonIDs.contains(scheduleID) else { return [] }
    let slugComment = makeComment(Self.slug, "주차 가능한가요?", scheduleID: scheduleID, at: SampleCrewDate.minutesAgo(2))
    let reply = makeComment(
      Self.leader,
      "봉천역 공영주차장 이용하시면 돼요.",
      scheduleID: scheduleID,
      parentID: slugComment.id,
      at: SampleCrewDate.minutesAgo(1)
    )
    let heukseok = makeComment(Self.heukseok, "초보도 참여 가능할까요?", scheduleID: scheduleID, at: SampleCrewFixture.day(-1, hour: 12))
    let gwanak = makeComment(Self.gwanak, "물건 3곳 다 내부도 볼 수 있나요?", scheduleID: scheduleID, at: SampleCrewDate.kst("2026-10-17 15:00"))
    let sillim = makeComment(Self.sillim, "지난번 크루 정리 자료가 정말 좋았어요.", scheduleID: scheduleID, at: SampleCrewDate.kst("2026-10-16 15:00"))
    let leaderNotice = makeComment(Self.leader, "우천 시에도 진행해요.", scheduleID: scheduleID, at: SampleCrewDate.kst("2026-10-15 15:00"))
    let mine = makeComment(Self.me, "모임 장소는 참가 확정 후에 알려주시나요?", scheduleID: scheduleID, at: SampleCrewDate.kst("2026-10-14 15:00"))
    let head = scheduleID == SampleCrewDetailFixture.myCrewID
      ? [slugComment.replacingReplies([reply]), heukseok, gwanak, leaderNotice, sillim, mine]
      : [slugComment.replacingReplies([reply]), heukseok, gwanak, sillim, mine, leaderNotice]
    // '댓글 24' 가 되도록 지난 댓글을 더한다 (다음 페이지 확인용).
    let fillers = Self.fillerAuthors.enumerated().map { index, author in
      makeComment(
        author,
        Self.fillerContents[index % Self.fillerContents.count],
        scheduleID: scheduleID,
        at: SampleCrewDate.kst("2026-10-13 15:00").addingTimeInterval(TimeInterval(-index * 86_400))
      )
    }
    return head + fillers
  }

  private func makeComment(
    _ author: Author,
    _ content: String,
    scheduleID: Int,
    parentID: Int? = nil,
    at date: Date
  ) -> CrewComment {
    nextID += 1
    return CrewComment(
      id: nextID,
      crewScheduleId: scheduleID,
      userId: author.userID,
      nickname: author.nickname,
      authorType: author.type,
      content: content,
      status: .active,
      parentCommentId: parentID,
      createdAt: date,
      updatedAt: date
    )
  }

  private static func editing(_ comment: CrewComment, content: String) -> CrewComment {
    CrewComment(
      id: comment.id,
      crewScheduleId: comment.crewScheduleId,
      userId: comment.userId,
      nickname: comment.nickname,
      authorType: comment.authorType,
      content: content,
      status: comment.status,
      parentCommentId: comment.parentCommentId,
      replies: comment.replies,
      createdAt: comment.createdAt,
      updatedAt: Date()
    )
  }

  private static let fillerAuthors: [Author] = [
    Author(userID: 51, nickname: "사당동주민", type: .generalUser),
    Author(userID: 52, nickname: "경매공부중", type: .crewMember),
    Author(userID: 53, nickname: "상도러", type: .generalUser),
    Author(userID: 54, nickname: "낙성대러", type: .generalUser),
    Author(userID: 55, nickname: "서울대입구", type: .crewMember),
    Author(userID: 56, nickname: "신대방러", type: .generalUser),
    Author(userID: 57, nickname: "노량진수험생", type: .generalUser),
    Author(userID: 58, nickname: "흑석동주민", type: .generalUser),
    Author(userID: 59, nickname: "대방동러", type: .crewMember),
    Author(userID: 60, nickname: "보라매러", type: .generalUser),
    Author(userID: 61, nickname: "신림토박이", type: .generalUser),
    Author(userID: 62, nickname: "관악산러", type: .generalUser),
    Author(userID: 63, nickname: "남현동러", type: .generalUser),
    Author(userID: 64, nickname: "봉천새댁", type: .generalUser),
    Author(userID: 65, nickname: "구로디지털", type: .generalUser),
    Author(userID: 66, nickname: "동작구토박이", type: .generalUser),
    Author(userID: 67, nickname: "숭실대생", type: .generalUser)
  ]

  private static let fillerContents = [
    "참가비에 자료비도 포함인가요?",
    "혼자 신청해도 괜찮을까요?",
    "주말 오전이라 딱 좋네요.",
    "물건별로 예상 낙찰가도 알려주시나요?",
    "다음에는 신림동도 해주세요."
  ]
}
