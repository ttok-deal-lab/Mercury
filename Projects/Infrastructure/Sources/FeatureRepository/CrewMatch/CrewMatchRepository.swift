//
//  CrewMatchRepository.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain
import Networking

public final class CrewMatchRepository: CrewMatchRepositoriable {
  private let signInInformation = MercuryContainer.shared.resolve(SignInInformationReadable.self)

  public init() { }

  public func applyMatch(scheduleId: Int, participantCount: Int) async throws -> CrewMatchApplication {
    let userID = try currentUserID()
    do {
      guard let application = try await CrewMatchAPI.apply(userID: userID, scheduleID: scheduleId, participantCount: participantCount)
        .request(CrewMatchApplicationDTO.self)
        .toCrewMatchApplication() else {
        throw MercuryError(.failToDeserializedDataToJSON)
      }
      return application
    } catch {
      throw CrewErrorMapper.map(error)
    }
  }

  public func fetchMatches(tab: CrewMatchTabType?, cursor: Int?, size: Int) async throws -> CrewCursorPage<CrewMatch> {
    let userID = try currentUserID()
    do {
      return try await CrewMatchAPI.list(userID: userID, tab: tab?.rawValue, cursor: cursor, size: size)
        .request(CrewCursorPageDTO<CrewMatchDTO>.self)
        .toPage { $0.toCrewMatch() }
    } catch {
      throw CrewErrorMapper.map(error)
    }
  }

  public func fetchMatchSummary() async throws -> CrewMatchSummary {
    let userID = try currentUserID()
    do {
      return try await CrewMatchAPI.summary(userID: userID)
        .request(CrewMatchSummaryDTO.self)
        .toCrewMatchSummary()
    } catch {
      throw CrewErrorMapper.map(error)
    }
  }

  public func fetchMatch(id: Int) async throws -> CrewMatch {
    let userID = try currentUserID()
    return try await requestMatch(.detail(userID: userID, matchID: id))
  }

  public func fetchRefundPreview(matchId: Int) async throws -> CrewRefundPreview {
    let userID = try currentUserID()
    do {
      return try await CrewMatchAPI.refundPreview(userID: userID, matchID: matchId)
        .request(CrewRefundPreviewDTO.self)
        .toCrewRefundPreview()
    } catch {
      throw CrewErrorMapper.map(error)
    }
  }

  public func cancelMatch(matchId: Int, reason: CrewCancelReasonType?, note: String?) async throws -> CrewMatch {
    let userID = try currentUserID()
    var body: [String: Any] = [:]
    body["reason"] = reason?.rawValue
    body["note"] = note
    return try await requestMatch(.cancel(userID: userID, matchID: matchId, body: body.isEmpty ? nil : body))
  }

  public func preparePayment(matchId: Int, usePoint: Int) async throws -> CrewPaymentPreparation {
    let userID = try currentUserID()
    do {
      guard let preparation = try await CrewMatchAPI.preparePayment(userID: userID, matchID: matchId, usePoint: usePoint)
        .request(CrewPaymentPreparationDTO.self)
        .toCrewPaymentPreparation() else {
        throw MercuryError(.failToDeserializedDataToJSON)
      }
      return preparation
    } catch {
      throw CrewErrorMapper.map(error)
    }
  }

  public func pay(matchId: Int, paymentNo: String?, payToken: String?, usePoint: Int?) async throws -> CrewOrder {
    let userID = try currentUserID()
    do {
      let body = payBody(paymentNo: paymentNo, payToken: payToken, usePoint: usePoint)
      guard let order = try await CrewMatchAPI.pay(userID: userID, matchID: matchId, body: body)
        .request(CrewOrderDTO.self)
        .toCrewOrder() else {
        throw MercuryError(.failToDeserializedDataToJSON)
      }
      return order
    } catch {
      throw CrewErrorMapper.map(error)
    }
  }

  // MARK: - private method

  private func requestMatch(_ api: CrewMatchAPI) async throws -> CrewMatch {
    do {
      guard let match = try await api.request(CrewMatchDTO.self).toCrewMatch() else {
        throw MercuryError(.failToDeserializedDataToJSON)
      }
      return match
    } catch {
      throw CrewErrorMapper.map(error)
    }
  }

  /// 결제 승인 본문. 값이 하나도 없으면 본문 없이 보낸다.
  private func payBody(paymentNo: String?, payToken: String?, usePoint: Int?) -> [String: Any]? {
    var body: [String: Any] = [:]
    body["paymentNo"] = paymentNo
    body["payToken"] = payToken
    body["usePoint"] = usePoint
    return body.isEmpty ? nil : body
  }

  private func currentUserID() throws -> Int {
    guard let userID = signInInformation.userInfo?.id else {
      throw MercuryError(.notFoundUser)
    }
    return userID
  }
}
