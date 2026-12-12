//
//  SampleCrewReportStore.swift
//  ReportSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 크루장 보고서 구매, 좋아요, 보고서 결제 주문의 샘플 상태. 사고 돌아오면 구매 후(C8)로 보이도록 앱이 켜져 있는 동안 기억한다.
final class SampleCrewReportStore: @unchecked Sendable {
  static let shared = SampleCrewReportStore()

  private var purchasedIDs = SampleCrewReportFixture.initiallyPurchasedIDs
  private var likedIDs: Set<Int> = []
  private var likeCounts: [Int: Int] = [:]
  /// 구매 요청으로 만든 결제 전 주문, 결제한 주문
  private var orders: [Int: CrewOrder] = [:]
  /// 결제 준비 때 고른 포인트. 결제창을 거치는 승인에는 포인트가 오지 않아 기억해 둔다.
  private var preparedPoints: [Int: Int] = [:]
  /// E7 로 올린 크루장 보고서 (크루 ID → 보고서 ID). 크루장 센터 임장 완료 카드가 판매 현황(C7-2)으로 가는지 보려고 기억한다.
  private var uploadedLeaderReportIDs: [Int: [Int]] = [:]

  /// 실행 인자 `-sampleUploadedReportSchedule <크루 ID>`: 그 크루에 크루장 보고서(901)를 올린 상태로 시작한다 (크루장 센터 임장 완료 카드 → C7-2 확인용).
  private init() {
    let scheduleID = UserDefaults.standard.integer(forKey: "sampleUploadedReportSchedule")
    if scheduleID > 0 {
      uploadedLeaderReportIDs[scheduleID] = [901]
    }
  }

  // MARK: - 보고서

  func leaderReport(scheduleID: Int, id: Int) throws -> CrewLeaderReport {
    guard let base = Self.baseLeaderReport(scheduleID: scheduleID, id: id) else {
      throw SampleUnavailableError(function: "fetchLeaderReport(\(id))")
    }
    return CrewLeaderReport(
      id: base.id,
      crewScheduleId: base.crewScheduleId,
      scheduleTitle: base.scheduleTitle,
      crewLeaderUserId: base.crewLeaderUserId,
      leaderName: base.leaderName,
      propertyId: base.propertyId,
      targetName: base.targetName,
      title: base.title,
      previewText: base.previewText,
      likeCount: likeCounts[id] ?? base.likeCount,
      price: base.price,
      memberPrice: base.memberPrice,
      applicablePrice: base.applicablePrice,
      isPurchased: purchasedIDs.contains(id) || base.isPurchased,
      isLiked: likedIDs.contains(id),
      createdAt: base.createdAt,
      pageCount: base.pageCount,
      previewPageCount: base.previewPageCount,
      fileName: base.fileName,
      fileSize: base.fileSize,
      sales: base.sales
    )
  }

  /// 미리보기는 앞 n쪽만 담은 파일. 전체는 산 보고서, 올린 크루장, 볼 수 있는 크루원 보고서만 연다.
  func fileURL(scheduleID: Int, reportID: Int, isPreview: Bool) throws -> CrewReportFileURL {
    if let report = Self.memberReport(scheduleID: scheduleID, id: reportID) {
      if reportID == SampleCrewReportFixture.lockedMemberReportID {
        throw CrewServerError(code: .reportLocked, statusCode: 403)
      }
      let url = try SampleReportPDF.fileURL(name: "sample-member-report-\(reportID)", title: report.title, pageCount: 8)
      return CrewReportFileURL(url: url, expiresAt: nil, pageCount: 8)
    }
    let report = try leaderReport(scheduleID: scheduleID, id: reportID)
    let canViewAll = report.isPurchased || report.sales != nil
    if !isPreview, !canViewAll {
      throw CrewServerError(code: .unknown, statusCode: 402)
    }
    let pageCount = isPreview ? report.previewPageCount : (report.pageCount ?? report.previewPageCount)
    let url = try SampleReportPDF.fileURL(
      name: "sample-leader-report-\(reportID)-\(isPreview ? "preview" : "full")",
      title: report.title,
      pageCount: pageCount
    )
    return CrewReportFileURL(url: url, expiresAt: nil, pageCount: pageCount)
  }

  func download(scheduleID: Int, reportID: Int) throws -> Data {
    let report = try leaderReport(scheduleID: scheduleID, id: reportID)
    guard report.isPurchased || report.sales != nil else {
      throw CrewServerError(code: .unknown, statusCode: 402)
    }
    return SampleReportPDF.data(title: report.title, pageCount: report.pageCount ?? report.previewPageCount)
  }

  /// 좋아요는 산 보고서만 누를 수 있어 응답은 크루원 보고서 모양(CrewReport)으로 개수만 돌려준다.
  func setLike(scheduleID: Int, reportID: Int, isOn: Bool) throws -> CrewReport {
    let report = try leaderReport(scheduleID: scheduleID, id: reportID)
    let wasOn = likedIDs.contains(reportID)
    if isOn != wasOn {
      if isOn { likedIDs.insert(reportID) } else { likedIDs.remove(reportID) }
      likeCounts[reportID] = max(report.likeCount + (isOn ? 1 : -1), 0)
    }
    return CrewReport(
      id: report.id,
      crewScheduleId: report.crewScheduleId,
      crewLeaderUserId: report.crewLeaderUserId,
      userId: report.crewLeaderUserId,
      authorType: .crewLeader,
      nickname: report.leaderName,
      propertyId: report.propertyId,
      targetName: report.targetName,
      title: report.title,
      previewText: report.previewText,
      description: nil,
      likeCount: likeCounts[reportID] ?? report.likeCount,
      fileName: report.fileName,
      fileSize: report.fileSize,
      status: .uploaded,
      visibility: .public,
      createdAt: report.createdAt,
      scheduleTitle: report.scheduleTitle
    )
  }

  // MARK: - 등록

  func recordUpload(scheduleID: Int, reportID: Int) {
    uploadedLeaderReportIDs[scheduleID, default: []].append(reportID)
  }

  /// 상세 보고서 섹션 샘플이 없는 크루라도 E7 로 올렸으면 그 보고서가 든 보고서 탭을 준다.
  func uploadedReportTab(scheduleID: Int) -> CrewReportTab? {
    guard let ids = uploadedLeaderReportIDs[scheduleID], !ids.isEmpty else { return nil }
    return CrewReportTab(
      leaderReports: ids.compactMap { try? leaderReport(scheduleID: scheduleID, id: $0) },
      memberReports: [],
      lockedMemberReportCount: 0,
      myReports: []
    )
  }

  // MARK: - 구매, 결제

  /// 구매 요청: 결제할 주문을 만든다. 이미 결제 전 주문이 있으면 그 주문을 돌려준다.
  func purchase(scheduleID: Int, reportID: Int) async throws -> CrewReportPurchase {
    try await Task.sleep(for: .milliseconds(300))
    let report = try leaderReport(scheduleID: scheduleID, id: reportID)
    if report.isPurchased {
      return CrewReportPurchase(purchaseId: 9_000 + reportID, reportId: reportID, orderId: 8_000 + reportID, price: report.applicablePrice, status: .paid, purchasedAt: Date())
    }
    let orderID = SampleAccountFixture.reportOrders.first { $0.reportId == reportID && $0.status == .ready }?.id ?? 8_000 + reportID
    if order(id: orderID) == nil {
      orders[orderID] = makeOrder(id: orderID, report: report, status: .ready, pointAmount: 0, paidAt: nil)
    }
    return CrewReportPurchase(purchaseId: 9_000 + reportID, reportId: reportID, orderId: orderID, price: report.applicablePrice, status: .pending, purchasedAt: nil)
  }

  func order(id: Int) -> CrewOrder? {
    orders[id] ?? SampleAccountFixture.reportOrders.first { $0.id == id }
  }

  func preparePayment(orderID: Int, usePoint: Int) async throws -> CrewPaymentPreparation {
    try await Task.sleep(for: .milliseconds(300))
    guard let order = order(id: orderID) else { throw SampleUnavailableError(function: "preparePayment(\(orderID))") }
    guard usePoint % 100 == 0, usePoint <= SampleAccountFixture.balance.balance, usePoint <= order.amount else {
      throw CrewServerError(code: .pointInvalidAmount, statusCode: 400)
    }
    let cashAmount = order.amount - usePoint
    preparedPoints[orderID] = usePoint
    return CrewPaymentPreparation(
      paymentNo: cashAmount > 0 ? "PAY-R\(orderID)" : nil,
      orderId: orderID,
      orderNo: order.orderNo,
      orderName: order.report?.title,
      amount: order.amount,
      pointAmount: usePoint,
      cashAmount: cashAmount,
      expiresAt: nil,
      provider: "manual"
    )
  }

  func pay(orderID: Int, usePoint: Int?) async throws -> CrewOrder {
    try await Task.sleep(for: .milliseconds(300))
    guard let order = order(id: orderID), let reportID = order.reportId, let scheduleID = order.crewScheduleId else {
      throw SampleUnavailableError(function: "pay(\(orderID))")
    }
    let report = try leaderReport(scheduleID: scheduleID, id: reportID)
    let paid = makeOrder(id: orderID, report: report, status: .paid, pointAmount: usePoint ?? preparedPoints[orderID] ?? 0, paidAt: Date())
    orders[orderID] = paid
    purchasedIDs.insert(reportID)
    return paid
  }

  // MARK: - private

  /// 내 샘플(역할별 보고서)에 없으면 내 크루 목록과 상세 보고서 섹션 샘플에서 찾는다 (그 카드를 눌러 들어온 경우).
  private static func baseLeaderReport(scheduleID: Int, id: Int) -> CrewLeaderReport? {
    SampleCrewReportFixture.leaderReport(id: id)
      ?? SampleCrewMyReportListFixture.joinedLeaderReports.first { $0.id == id }
      ?? SampleCrewReportSectionFixture.reportTab(scheduleID: scheduleID)?.leaderReports.first { $0.id == id }
  }

  private static func memberReport(scheduleID: Int, id: Int) -> CrewReport? {
    SampleCrewReportFixture.memberReport(id: id)
      ?? SampleCrewMyReportListFixture.myMemberReports.first { $0.id == id }
      ?? SampleCrewReportSectionFixture.reportTab(scheduleID: scheduleID)?.memberReports.first { $0.id == id }
  }

  private func makeOrder(id: Int, report: CrewLeaderReport, status: CrewOrderStatusType, pointAmount: Int, paidAt: Date?) -> CrewOrder {
    CrewOrder(
      id: id,
      orderNo: "R\(id)",
      productType: .reportPurchase,
      crewScheduleId: report.crewScheduleId,
      crewMatchId: nil,
      reportId: report.id,
      amount: report.applicablePrice,
      pointAmount: pointAmount,
      cashAmount: report.applicablePrice - pointAmount,
      status: status,
      paidAt: paidAt,
      createdAt: Date(),
      report: CrewOrderReport(
        reportId: report.id,
        crewScheduleId: report.crewScheduleId,
        title: report.title,
        targetName: report.targetName,
        leaderName: report.leaderName,
        priceType: report.isMemberPriceApplied ? .member : .list
      )
    )
  }
}
