//
//  CrewNoticeUsecasable.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

public protocol CrewNoticeUsecasable {
  /// 크루장 공지 목록 (최신순). 크루장과 참가 확정 크루원이 아니면 403 으로 실패한다.
  func fetchNotices(scheduleId: Int, cursor: Int?) async throws -> CrewCursorPage<CrewScheduleNotice>
  /// 크루장 공지 작성. 내용은 앞뒤 공백을 빼고 1~500자
  func createNotice(scheduleId: Int, content: String) async throws -> CrewScheduleNotice
  func updateNotice(scheduleId: Int, noticeId: Int, content: String) async throws -> CrewScheduleNotice
  func deleteNotice(scheduleId: Int, noticeId: Int) async throws
}
