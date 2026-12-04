//
//  CrewReportRepository.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain
import Networking

public final class CrewReportRepository: CrewReportRepositoriable {
  private let signInInformation = MercuryContainer.shared.resolve(SignInInformationReadable.self)

  public init() { }

  public func fetchReportTab(scheduleId: Int) async throws -> CrewReportTab {
    do {
      return try await CrewReportAPI.tab(viewerUserID: viewerUserID, scheduleID: scheduleId)
        .request(CrewReportTabDTO.self)
        .toCrewReportTab()
    } catch {
      throw CrewErrorMapper.map(error)
    }
  }

  public func fetchLeaderReport(scheduleId: Int, reportId: Int) async throws -> CrewLeaderReport {
    do {
      guard let report = try await CrewReportAPI.leaderReport(viewerUserID: viewerUserID, scheduleID: scheduleId, reportID: reportId)
        .request(CrewReportPreviewDTO.self)
        .toCrewLeaderReport() else {
        throw MercuryError(.failToDeserializedDataToJSON)
      }
      return report
    } catch {
      throw CrewErrorMapper.map(error)
    }
  }

  public func fetchPreviewURL(scheduleId: Int, reportId: Int) async throws -> CrewReportFileURL {
    try await requestFileURL(.previewURL(scheduleID: scheduleId, reportID: reportId))
  }

  public func fetchViewURL(scheduleId: Int, reportId: Int) async throws -> CrewReportFileURL {
    let userID = try currentUserID()
    return try await requestFileURL(.viewURL(userID: userID, scheduleID: scheduleId, reportID: reportId))
  }

  public func downloadReport(scheduleId: Int, reportId: Int) async throws -> Data {
    let userID = try currentUserID()
    do {
      return try await CrewReportAPI.download(userID: userID, scheduleID: scheduleId, reportID: reportId).requestData()
    } catch {
      throw CrewErrorMapper.map(error)
    }
  }

  public func fetchLeaderReports(salesId: Int) async throws -> [CrewLeaderReport] {
    do {
      return try await CrewReportAPI.bySales(viewerUserID: viewerUserID, salesID: salesId)
        .request([CrewReportPreviewDTO].self)
        .compactMap { $0.toCrewLeaderReport() }
    } catch {
      throw CrewErrorMapper.map(error)
    }
  }

  public func fetchMyMemberReports(cursor: Int?, size: Int) async throws -> CrewCursorPage<CrewReport> {
    let userID = try currentUserID()
    do {
      return try await CrewReportAPI.myMemberReports(userID: userID, cursor: cursor, size: size)
        .request(CrewCursorPageDTO<CrewReportDTO>.self)
        .toPage { $0.toCrewReport() }
    } catch {
      throw CrewErrorMapper.map(error)
    }
  }

  public func fetchJoinedLeaderReports(cursor: Int?, size: Int) async throws -> CrewCursorPage<CrewLeaderReport> {
    let userID = try currentUserID()
    do {
      return try await CrewReportAPI.joinedLeaderReports(userID: userID, cursor: cursor, size: size)
        .request(CrewCursorPageDTO<CrewReportPreviewDTO>.self)
        .toPage { $0.toCrewLeaderReport() }
    } catch {
      throw CrewErrorMapper.map(error)
    }
  }

  public func uploadMemberReport(_ request: CrewMemberReportUploadRequest) async throws -> CrewReport {
    let userID = try currentUserID()
    var query: [String: Any] = ["title": request.title, "visibility": request.visibility.rawValue]
    query["propertyId"] = request.propertyId
    return try await requestReport(
      .uploadMember(userID: userID, scheduleID: request.scheduleId, query: query, form: fileForm(request.file))
    )
  }

  public func uploadLeaderReport(_ request: CrewLeaderReportUploadRequest) async throws -> CrewReport {
    let userID = try currentUserID()
    var query: [String: Any] = ["title": request.title]
    query["propertyId"] = request.propertyId
    query["previewText"] = request.previewText
    return try await requestReport(
      .uploadLeader(userID: userID, scheduleID: request.scheduleId, query: query, form: fileForm(request.file))
    )
  }

  public func setLike(scheduleId: Int, reportId: Int, isOn: Bool) async throws -> CrewReport {
    let userID = try currentUserID()
    return try await requestReport(.like(userID: userID, scheduleID: scheduleId, reportID: reportId, isOn: isOn))
  }

  public func purchaseLeaderReport(scheduleId: Int, reportId: Int) async throws -> CrewReportPurchase {
    let userID = try currentUserID()
    do {
      guard let purchase = try await CrewReportAPI.purchase(userID: userID, scheduleID: scheduleId, reportID: reportId)
        .request(CrewReportPurchaseDTO.self)
        .toCrewReportPurchase() else {
        throw MercuryError(.failToDeserializedDataToJSON)
      }
      return purchase
    } catch {
      throw CrewErrorMapper.map(error)
    }
  }

  // MARK: - private method

  /// 로그인 전에도 볼 수 있는 조회라 없으면 헤더를 뺀다.
  private var viewerUserID: Int? {
    signInInformation.userInfo?.id
  }

  private func fileForm(_ file: CrewAttachmentFile) -> MultipartFormData {
    var form = MultipartFormData()
    form.appendFile(name: "file", fileName: file.fileName, mimeType: file.mimeType, data: file.data)
    return form
  }

  private func requestReport(_ api: CrewReportAPI) async throws -> CrewReport {
    do {
      guard let report = try await api.request(CrewReportDTO.self).toCrewReport() else {
        throw MercuryError(.failToDeserializedDataToJSON)
      }
      return report
    } catch {
      throw CrewErrorMapper.map(error)
    }
  }

  private func requestFileURL(_ api: CrewReportAPI) async throws -> CrewReportFileURL {
    do {
      guard let fileURL = try await api.request(CrewReportFileUrlDTO.self).toCrewReportFileURL() else {
        throw MercuryError(.failToDeserializedDataToJSON)
      }
      return fileURL
    } catch {
      throw CrewErrorMapper.map(error)
    }
  }

  private func currentUserID() throws -> Int {
    guard let userID = signInInformation.userInfo?.id else {
      throw MercuryError(.notFoundUser)
    }
    return userID
  }
}
