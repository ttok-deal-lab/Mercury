//
//  CrewLeaderRepository.swift
//  Infrastructure
//
//  Created by 최수훈 on 10/10/26.
//

import Foundation

import AppFoundation
import Networking
import Domain

public final class CrewLeaderRepository: CrewLeaderRepositoriable {
  private let signInInformation = MercuryContainer.shared.resolve(SignInInformationReadable.self)
  
  public init() { }
  
  public func fetchMyCrewLeaderInfo() async throws -> CrewLeaderInfo? {
    guard let userID = signInInformation.userInfo?.id else {
      throw MercuryError(.notFoundUser)
    }
    do {
      let dto = try await CrewLeaderAPI.myCrewLeaderInfo(userID: userID)
        .request(CrewLeaderInfoDTO.self)
      return dto.toCrewLeaderInfo(fallbackUserId: userID)
    } catch let error as HTTPStatusError where error.statusCode == 404 {
      // 아직 크루장 신청을 하지 않은 사용자. 에러가 아니라 "정보 없음" 으로 돌려준다.
      return nil
    }
  }
  
  public func applyCrewLeader(_ request: CrewLeaderApplyRequest) async throws -> CrewLeaderInfo {
    guard let userID = signInInformation.userInfo?.id else {
      throw MercuryError(.notFoundUser)
    }
    // API 5판: request 파트(JSON) + portfolio(PDF), profileImage(JPEG/PNG/WEBP) 파일 파트
    var body: [String: Any] = [
      "leaderName": request.leaderName,
      "activityRegion": request.activityRegions.joined(separator: ", "),
      "snsLinks": request.snsLinks.map { ["name": $0.name, "url": $0.url] },
      "contact": request.contact
    ]
    body["introduction"] = request.introduction
    body["investmentYears"] = request.investmentYears
    body["certifications"] = request.certifications
    
    var form = MultipartFormData()
    try form.appendJSON(name: "request", object: body)
    if let file = request.portfolioFile {
      form.appendFile(name: "portfolio", fileName: file.fileName, mimeType: file.mimeType, data: file.data)
    }
    if let file = request.profileImageFile {
      form.appendFile(name: "profileImage", fileName: file.fileName, mimeType: file.mimeType, data: file.data)
    }
    
    do {
      let dto = try await CrewLeaderAPI.apply(userID: userID, form: form)
        .request(CrewLeaderInfoDTO.self)
      return dto.toCrewLeaderInfo(fallbackUserId: userID)
    } catch {
      throw CrewErrorMapper.map(error)
    }
  }
  
  public func fetchCrewLeader(userId: Int) async throws -> CrewLeaderInfo {
    do {
      return try await CrewLeaderAPI.publicProfile(leaderUserID: userId)
        .request(CrewLeaderInfoDTO.self)
        .toCrewLeaderInfo(fallbackUserId: userId)
    } catch {
      throw CrewErrorMapper.map(error)
    }
  }
  
  public func fetchLeaderSchedules(
    leaderUserId: Int,
    tab: CrewLeaderProfileTabType,
    cursor: Int?,
    size: Int
  ) async throws -> CrewCursorPage<CrewSchedule> {
    do {
      return try await CrewLeaderAPI.leaderSchedules(
        viewerUserID: signInInformation.userInfo?.id,
        leaderUserID: leaderUserId,
        tab: tab.rawValue,
        cursor: cursor,
        size: size
      )
      .request(CrewCursorPageDTO<CrewScheduleDTO>.self)
      .toPage { $0.toCrewSchedule() }
    } catch {
      throw CrewErrorMapper.map(error)
    }
  }
}
