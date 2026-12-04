//
//  CrewCommentAuthorLabelView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import UIComponent

/// 작성자 이름 옆 배지. 크루장은 파랑, 크루원은 회색, 그 밖의 사람은 배지가 없다.
struct CrewCommentAuthorLabelView: View {

  let authorType: CrewUserType

  var body: some View {
    switch authorType {
    case .crewLeader:
      CrewStatusLabelView(title: L10n.crewDetailLeader, tone: .primary)
    case .crewMember:
      CrewStatusLabelView(title: L10n.reportLeaderCenterCrewMember, tone: .neutral)
    case .generalUser, .error:
      EmptyView()
    }
  }
}
