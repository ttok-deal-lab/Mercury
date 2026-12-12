//
//  CrewIntroTemplateRepository.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain
import Networking

public final class CrewIntroTemplateRepository: CrewIntroTemplateRepositoriable {
  private let signInInformation = MercuryContainer.shared.resolve(SignInInformationReadable.self)

  public init() { }

  public func fetchTemplates() async throws -> CrewIntroTemplateList {
    let userID = try currentUserID()
    do {
      return try await CrewIntroTemplateAPI.list(userID: userID)
        .request(CrewLeaderIntroTemplatesDTO.self)
        .toCrewIntroTemplateList()
    } catch {
      throw CrewErrorMapper.map(error)
    }
  }

  public func createTemplate(name: String, content: String, isRepresentative: Bool) async throws -> CrewIntroTemplate {
    let userID = try currentUserID()
    let body = templateBody(name: name, content: content, isRepresentative: isRepresentative)
    return try await requestTemplate(.create(userID: userID, body: body))
  }

  public func updateTemplate(id: Int, name: String, content: String, isRepresentative: Bool) async throws -> CrewIntroTemplate {
    let userID = try currentUserID()
    let body = templateBody(name: name, content: content, isRepresentative: isRepresentative)
    return try await requestTemplate(.update(userID: userID, templateID: id, body: body))
  }

  public func deleteTemplate(id: Int) async throws {
    let userID = try currentUserID()
    do {
      try await CrewIntroTemplateAPI.delete(userID: userID, templateID: id).request()
    } catch {
      throw CrewErrorMapper.map(error)
    }
  }

  public func copyTemplate(id: Int) async throws -> CrewIntroTemplate {
    let userID = try currentUserID()
    return try await requestTemplate(.copy(userID: userID, templateID: id))
  }

  public func setRepresentative(id: Int) async throws -> CrewIntroTemplate {
    let userID = try currentUserID()
    return try await requestTemplate(.setRepresentative(userID: userID, templateID: id))
  }

  public func fetchPreviousIntros(cursor: Int?, size: Int) async throws -> CrewCursorPage<CrewPreviousLeaderIntro> {
    let userID = try currentUserID()
    do {
      return try await CrewIntroTemplateAPI.previousCrews(userID: userID, cursor: cursor, size: size)
        .request(CrewCursorPageDTO<CrewPreviousLeaderIntroDTO>.self)
        .toPage { $0.toCrewPreviousLeaderIntro() }
    } catch {
      throw CrewErrorMapper.map(error)
    }
  }

  // MARK: - private method

  /// 대표가 아닌 것으로 바꾸는 요청은 서버가 409 로 거절하므로 대표로 올릴 때만 값을 보낸다.
  private func templateBody(name: String, content: String, isRepresentative: Bool) -> [String: Any] {
    var body: [String: Any] = ["name": name, "content": content]
    if isRepresentative {
      body["representative"] = true
    }
    return body
  }

  private func requestTemplate(_ api: CrewIntroTemplateAPI) async throws -> CrewIntroTemplate {
    do {
      guard let template = try await api.request(CrewLeaderIntroTemplateDTO.self).toCrewIntroTemplate() else {
        throw MercuryError(.failToDeserializedDataToJSON)
      }
      return template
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
