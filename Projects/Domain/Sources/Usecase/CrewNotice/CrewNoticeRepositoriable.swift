//
//  CrewNoticeRepositoriable.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

public protocol CrewNoticeRepositoriable {
  /// 크루장 공지 목록 (최신순). 크루장과 참가 확정 크루원만 볼 수 있다.
  func fetchNotices(scheduleId: Int, cursor: Int?, size: Int) async throws -> CrewCursorPage<CrewScheduleNotice>
  func createNotice(scheduleId: Int, content: String) async throws -> CrewScheduleNotice
  func updateNotice(scheduleId: Int, noticeId: Int, content: String) async throws -> CrewScheduleNotice
  func deleteNotice(scheduleId: Int, noticeId: Int) async throws
}
