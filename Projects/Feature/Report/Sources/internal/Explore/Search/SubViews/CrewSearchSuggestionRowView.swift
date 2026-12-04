//
//  CrewSearchSuggestionRowView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import UIComponent

/// 자동완성 한 줄. 검색어와 일치하는 부분은 primary 로, 지역의 상위 이름은 옅게 보여준다.
struct CrewSearchSuggestionRowView: View {

  let suggestion: CrewSearchSuggestion
  let keyword: String

  var body: some View {
    HStack(spacing: 10) {
      icon
        .renderingMode(.template)
        .resizable()
        .frame(width: 18, height: 18)
        .foregroundStyle(Asset.Colors.neutralSubtle.color)

      (highlighted(primaryText) + secondaryText)
        .fonts(.bodySmallMedium)
        .lineLimit(1)

      Spacer(minLength: 0)
    }
    .padding(.horizontal, 20)
    .padding(.vertical, 12)
    .contentShape(Rectangle())
  }

  // MARK: - private method

  private var icon: Image {
    switch suggestion.type {
    case .region: Asset.Images.location.image
    case .schedule: Asset.Images.listThreeLine.image
    case .leader: Asset.Images.person.image
    }
  }

  /// 지역은 가장 좁은 단위 이름을 앞에 둔다. 예) 봉천동
  private var primaryText: String {
    guard suggestion.type == .region, let region = suggestion.region else { return suggestion.label }
    return region.district ?? region.city ?? region.province
  }

  /// 지역의 상위 이름. 예) 서울 관악구
  private var secondaryText: Text {
    guard suggestion.type == .region, let region = suggestion.region else { return Text("") }
    var parents: [String] = []
    if region.city != nil || region.district != nil {
      parents.append(CrewFormat.shortProvinceName(region.province))
    }
    if region.district != nil, let city = region.city {
      parents.append(city)
    }
    guard !parents.isEmpty else { return Text("") }
    return Text(" " + parents.joined(separator: " "))
      .foregroundStyle(Asset.Colors.neutralSubtler.color)
  }

  private func highlighted(_ text: String) -> Text {
    guard !keyword.isEmpty, let range = text.range(of: keyword, options: .caseInsensitive) else {
      return Text(text).foregroundStyle(Asset.Colors.neutral.color)
    }
    return Text(text[..<range.lowerBound]).foregroundStyle(Asset.Colors.neutral.color)
      + Text(text[range]).foregroundStyle(Asset.Colors.primary.color)
      + Text(text[range.upperBound...]).foregroundStyle(Asset.Colors.neutral.color)
  }
}
