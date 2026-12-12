//
//  CrewLeaderUsecase.swift
//  Domain
//
//  Created by 최수훈 on 10/10/26.
//

import Foundation

import AppFoundation

public final class CrewLeaderUsecase: CrewLeaderUsecasable {
  
  /// 스펙 기본값과 같은 페이지 크기
  private let schedulePageSize = 20
  private let repository: CrewLeaderRepositoriable
  
  public init(repository: CrewLeaderRepositoriable) {
    self.repository = repository
  }
  
  public func fetchMyCrewLeaderInfo() async throws -> CrewLeaderInfo? {
    try await repository.fetchMyCrewLeaderInfo()
  }
  
  public func applyCrewLeader(_ request: CrewLeaderApplyRequest) async throws -> CrewLeaderInfo {
    let files = [request.portfolioFile, request.profileImageFile].compactMap { $0 }
    if files.contains(where: { $0.data.count > CrewAttachmentFile.maxByteCount }) {
      throw CrewServerError(code: .fileTooLarge, statusCode: 413)
    }
    guard Self.isValid(request) else {
      throw MercuryError(.crewInvalidRequest)
    }
    return try await repository.applyCrewLeader(request)
  }
  
  public func updateCrewLeader(_ request: CrewLeaderUpdateRequest) async throws -> CrewLeaderInfo {
    let files = [request.portfolioFile, request.profileImageFile].compactMap { $0 }
    if files.contains(where: { $0.data.count > CrewAttachmentFile.maxByteCount }) {
      throw CrewServerError(code: .fileTooLarge, statusCode: 413)
    }
    let isBlank: (String) -> Bool = { $0.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty }
    guard !isBlank(request.leaderName),
          !request.activityRegions.isEmpty,
          !isBlank(request.contact),
          (1...10).contains(request.snsLinks.count),
          request.snsLinks.allSatisfy(Self.isValidLink) else {
      throw MercuryError(.crewInvalidRequest)
    }
    return try await repository.updateCrewLeader(request)
  }
  
  /// 서버가 400 으로 거절하는 조건을 미리 거른다 (API 5판 크루장 신청).
  static func isValid(_ request: CrewLeaderApplyRequest) -> Bool {
    let isBlank: (String) -> Bool = { $0.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty }
    guard !isBlank(request.leaderName),
          !request.activityRegions.isEmpty,
          !isBlank(request.contact),
          (1...10).contains(request.snsLinks.count),
          (request.introduction?.count ?? 0) <= 1_000 else {
      return false
    }
    return request.snsLinks.allSatisfy(Self.isValidLink)
  }
  
  /// 이름 1~10자, 주소는 http 또는 https 로 시작하고 500자 이하
  public static func isValidLink(_ link: CrewSnsLink) -> Bool {
    let url = link.url.lowercased()
    guard (1...10).contains(link.name.count), link.url.count <= 500 else { return false }
    for scheme in ["https://", "http://"] where url.hasPrefix(scheme) {
      // 스킴 뒤에 주소가 있어야 한다.
      return url.count > scheme.count
    }
    return false
  }
  
  public func fetchCrewLeader(userId: Int) async throws -> CrewLeaderInfo {
    try await repository.fetchCrewLeader(userId: userId)
  }
  
  public func fetchLeaderSchedules(
    leaderUserId: Int,
    tab: CrewLeaderProfileTabType,
    cursor: Int?
  ) async throws -> CrewCursorPage<CrewSchedule> {
    try await repository.fetchLeaderSchedules(leaderUserId: leaderUserId, tab: tab, cursor: cursor, size: schedulePageSize)
  }
}
