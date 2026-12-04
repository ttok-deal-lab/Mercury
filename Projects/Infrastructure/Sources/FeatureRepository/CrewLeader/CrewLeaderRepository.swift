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
    guard let userInfo = signInInformation.userInfo else {
      throw MercuryError(.notFoundUser)
    }
    var body: [String: Any] = [
      "leaderName": userInfo.name,
      "snsLinks": request.snsLinks
    ]
    body["introduction"] = request.introduction
    body["contact"] = request.contact
    body["investmentYears"] = request.investmentYears
    
    var form = MultipartFormData()
    try form.appendJSON(name: "request", object: body)
    if let file = request.portfolioFile {
      // HTML 스펙의 portfolioFile 이 아니라 서버 OpenAPI 의 파트 이름(portfolio) 을 따른다.
      form.appendFile(name: "portfolio", fileName: file.fileName, mimeType: file.mimeType, data: file.data)
    }
    
    do {
      let dto = try await CrewLeaderAPI.apply(userID: userInfo.id, form: form)
        .request(CrewLeaderInfoDTO.self)
      return dto.toCrewLeaderInfo(fallbackUserId: userInfo.id)
    } catch {
      throw CrewHTTPErrorMapper.map(error, conflict: .crewLeaderAlreadyApplied)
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
