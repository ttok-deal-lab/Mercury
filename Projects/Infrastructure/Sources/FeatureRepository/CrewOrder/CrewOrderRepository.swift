//
//  CrewOrderRepository.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain
import Networking

public final class CrewOrderRepository: CrewOrderRepositoriable {
  private let signInInformation = MercuryContainer.shared.resolve(SignInInformationReadable.self)

  public init() { }

  public func fetchOrders(productType: CrewProductType?, cursor: Int?, size: Int) async throws -> CrewCursorPage<CrewOrder> {
    let userID = try currentUserID()
    do {
      return try await CrewOrderAPI.list(userID: userID, productType: productType?.rawValue, cursor: cursor, size: size)
        .request(CrewCursorPageDTO<CrewOrderDTO>.self)
        .toPage { $0.toCrewOrder() }
    } catch {
      throw CrewErrorMapper.map(error)
    }
  }

  public func fetchOrder(id: Int) async throws -> CrewOrder {
    let userID = try currentUserID()
    return try await requestOrder(.detail(userID: userID, orderID: id))
  }

  public func preparePayment(orderId: Int, usePoint: Int) async throws -> CrewPaymentPreparation {
    let userID = try currentUserID()
    do {
      guard let preparation = try await CrewOrderAPI.preparePayment(userID: userID, orderID: orderId, usePoint: usePoint)
        .request(CrewPaymentPreparationDTO.self)
        .toCrewPaymentPreparation() else {
        throw MercuryError(.failToDeserializedDataToJSON)
      }
      return preparation
    } catch {
      throw CrewErrorMapper.map(error)
    }
  }

  public func pay(orderId: Int, paymentNo: String?, payToken: String?, usePoint: Int?) async throws -> CrewOrder {
    let userID = try currentUserID()
    let body = payBody(paymentNo: paymentNo, payToken: payToken, usePoint: usePoint)
    return try await requestOrder(.pay(userID: userID, orderID: orderId, body: body))
  }

  // MARK: - private method

  private func requestOrder(_ api: CrewOrderAPI) async throws -> CrewOrder {
    do {
      guard let order = try await api.request(CrewOrderDTO.self).toCrewOrder() else {
        throw MercuryError(.failToDeserializedDataToJSON)
      }
      return order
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
