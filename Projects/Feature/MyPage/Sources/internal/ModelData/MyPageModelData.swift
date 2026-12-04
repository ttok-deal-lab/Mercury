//
//  MyPageModelData.swift
//  Profile
//
//  Created by 송하민 on 8/3/24.
//

import SwiftUI
import Combine

import AppFoundation
import Domain
import UIComponent
import Router


@MainActor
@Observable
final class MyPageModelData {

  // MARK: - internal property

  var userProfile: UserProfileInfo?
  /// 참여 중인 크루 수 (결제 대기 + 참가 확정). 못 받았으면 nil 이라 행 오른쪽을 비운다.
  var inProgressCount: Int?
  /// 보유 포인트
  var pointBalance: Int?
  /// 운영 중인 크루 수 (모집 중 + 성사). 활동 중 크루장일 때만 있다.
  var operatingCount: Int?

  // MARK: - private property
  private let mypageUsecase: MyPageUsecasable
  private let crewMatchUsecase: CrewMatchUsecasable
  private let crewOperationUsecase: CrewOperationUsecasable
  private let crewPointUsecase: CrewPointUsecasable
  private let crewLeaderUsecase: CrewLeaderUsecasable
  /// 크루장 센터를 눌렀을 때 갈 곳을 정하는 내 크루장 정보. nil 은 미신청이다.
  @ObservationIgnored private var crewLeaderInfo: CrewLeaderInfo?
  /// crewLeaderInfo 를 한 번이라도 받았는지. 못 받은 채로 누르면 그때 다시 받는다.
  @ObservationIgnored private var hasLoadedCrewLeader = false

  // MARK: - life cycle

  init(
    mypageUsecase: MyPageUsecasable,
    crewMatchUsecase: CrewMatchUsecasable,
    crewOperationUsecase: CrewOperationUsecasable,
    crewPointUsecase: CrewPointUsecasable,
    crewLeaderUsecase: CrewLeaderUsecasable
  ) {
    self.mypageUsecase = mypageUsecase
    self.crewMatchUsecase = crewMatchUsecase
    self.crewOperationUsecase = crewOperationUsecase
    self.crewPointUsecase = crewPointUsecase
    self.crewLeaderUsecase = crewLeaderUsecase
  }

  // MARK: - internal method

  /// 화면에 들어올 때마다 프로필과 건수를 다시 받는다.
  /// 닉네임을 바꾸거나 크루에 참가하고 돌아오면 값이 바뀌어 있기 때문이다.
  /// 프로필을 처음 받을 때 실패한 경우에만 오류를 던진다. 건수는 못 받아도 메뉴는 쓸 수 있어 조용히 비운다.
  func load() async throws {
    async let summary: Void = loadCrewSummary()
    do {
      self.userProfile = try await mypageUsecase.fetchUserProfile()
    } catch {
      await summary
      if userProfile == nil { throw error }
      return
    }
    await summary
  }

  /// 크루장 센터 행의 이동 화면. 크루장 → 센터(D4), 반려 → 신청 폼(D2), 그 밖(미신청, 등록 취소, 심사 중) → 신청 안내(D1).
  /// 심사 중의 신청 내용 화면(D2-1)은 크루장 신청 story 에서 연결한다.
  func crewLeaderCenterRoute() async throws -> ReportRoute.Route {
    if !hasLoadedCrewLeader {
      try await loadCrewLeader()
    }
    switch crewLeaderInfo?.status {
    case .active:
      return .crewLeaderCenter
    case .rejected:
      return .crewLeaderApplyDetail
    case .pending:
      // 심사 중이면 낸 신청 내용(D2-1)을 보여준다 (임장크루 탭 배너와 같게).
      return .crewLeaderApplication
    default:
      return .crewLeaderApply
    }
  }

  func openMail() async {
    let recipient = L10n.mypageSlugEmailAddress // 받는 사람
    let title = L10n.mypageChatTitle            // 제목
    let body = L10n.mypageChatBody              // 본문

    // 메일 앱을 여는 것뿐이라 실패해도 알릴 것이 없다 (메일 앱이 없으면 MailManager 가 안내한다).
    try? await self.mypageUsecase.openMail(
      recipent: recipient,
      title: title,
      body: body
    )
  }

  // MARK: - private method

  private func loadCrewSummary() async {
    async let matchSummary = try? crewMatchUsecase.fetchMatchSummary()
    async let pointBalance = try? crewPointUsecase.fetchBalance()
    async let leader: Void? = try? loadCrewLeader()

    self.inProgressCount = await matchSummary?.inProgressCount
    self.pointBalance = await pointBalance?.balance
    _ = await leader

    // 운영 중 건수는 활동 중 크루장만 받을 수 있다 (아니면 404).
    if crewLeaderInfo?.isActive == true {
      self.operatingCount = try? await crewOperationUsecase.fetchSummary().operatingCount
    } else {
      self.operatingCount = nil
    }
  }

  private func loadCrewLeader() async throws {
    self.crewLeaderInfo = try await crewLeaderUsecase.fetchMyCrewLeaderInfo()
    self.hasLoadedCrewLeader = true
  }
}
