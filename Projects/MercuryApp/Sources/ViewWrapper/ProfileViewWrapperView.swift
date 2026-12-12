//
//  MyPageViewWrapperView.swift
//  MercuryApp
//
//  Created by 송하민 on 4/13/25.
//

import SwiftUI
import Combine

import Domain
import Router
import MyPage
import Infrastructure

public struct MyPageViewWrapperView: View, MyPageViewable {

  let hostView: MyPageView

  public init() {
    self.hostView = MyPageView(
      userProfileUsecase: MyPageUsecase(
        repository: MyPageRepository(),
        mailManager: MailManager()
      ),
      crewMatchUsecase: CrewMatchUsecase(repository: CrewMatchRepository()),
      crewOperationUsecase: CrewOperationUsecase(repository: CrewOperationRepository()),
      crewPointUsecase: CrewPointUsecase(repository: CrewPointRepository()),
      crewLeaderUsecase: CrewLeaderUsecase(repository: CrewLeaderRepository())
    )
  }

  public var body: some View {
    hostView
  }
}
