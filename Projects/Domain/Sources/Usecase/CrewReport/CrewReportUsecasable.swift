//
//  CrewReportUsecasable.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 보고서 조회, 등록, 구매. 서버가 거절한 이유는 CrewServerError 의 code 와 statusCode 로 온다.
public protocol CrewReportUsecasable {
  /// 크루 상세의 보고서 섹션
  func fetchReportTab(scheduleId: Int) async throws -> CrewReportTab
  /// 크루장 보고서 한 건 (가격, 구매 여부, 올린 크루장에게는 판매 현황)
  func fetchLeaderReport(scheduleId: Int, reportId: Int) async throws -> CrewLeaderReport
  /// 미리보기 PDF (앞 3쪽). 미리보기가 없으면 404
  func fetchPreviewURL(scheduleId: Int, reportId: Int) async throws -> CrewReportFileURL
  /// 전체 PDF 를 앱에서 여는 URL. 사지 않은 크루장 보고서는 402, 잠긴 크루원 보고서는 reportLocked
  func fetchViewURL(scheduleId: Int, reportId: Int) async throws -> CrewReportFileURL
  /// PDF 파일 내려받기. 실패 조건은 fetchViewURL 과 같다.
  func downloadReport(scheduleId: Int, reportId: Int) async throws -> Data
  /// 물건이 대상인 크루장 보고서 (매물 상세)
  func fetchLeaderReports(salesId: Int) async throws -> [CrewLeaderReport]
  /// 내가 올린 크루원 보고서 (최신순)
  func fetchMyMemberReports(cursor: Int?) async throws -> CrewCursorPage<CrewReport>
  /// 내가 참가한 크루의 크루장 보고서 (최신순)
  func fetchJoinedLeaderReports(cursor: Int?) async throws -> CrewCursorPage<CrewLeaderReport>
  /// 크루원 보고서 등록. 실패: fileTooLarge, fileNotPDF, reportAlreadyExists, reportTargetInvalid, reportVisibilityInvalid
  func uploadMemberReport(_ request: CrewMemberReportUploadRequest) async throws -> CrewReport
  /// 크루장 보고서 등록. 실패: fileTooLarge, fileNotPDF, reportAlreadyExists, reportTargetInvalid
  func uploadLeaderReport(_ request: CrewLeaderReportUploadRequest) async throws -> CrewReport
  /// 좋아요, 취소. 바뀐 좋아요 수가 담긴 보고서를 돌려준다.
  func setLike(scheduleId: Int, reportId: Int, isOn: Bool) async throws -> CrewReport
  /// 크루장 보고서 구매 주문. 받은 orderId 로 결제한다 (CrewOrderUsecasable).
  func purchaseLeaderReport(scheduleId: Int, reportId: Int) async throws -> CrewReportPurchase
}
