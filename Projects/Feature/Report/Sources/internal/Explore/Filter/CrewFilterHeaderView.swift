//
//  CrewFilterHeaderView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import UIComponent

/// 필터 칩 줄과 건수, 정렬 줄. 목록과 검색 결과가 함께 쓰고, 스크롤해도 위에 남도록 섹션 헤더로 둔다.
struct CrewFilterHeaderView: View {

  let filter: CrewFilterModelData
  /// 건수 앞 제목. 예) 모집중, 검색결과
  let title: String
  /// 모르면 건수를 생략한다.
  let totalCount: Int?

  var body: some View {
    VStack(alignment: .leading, spacing: .zero) {
      ReportCrewFilterBarView(
        isUpcomingIncluded: filter.isUpcomingIncluded,
        regionTitle: filter.regionChipTitle,
        feeTitle: filter.feeChipTitle,
        visitDateTitle: filter.visitDateChipTitle,
        onTapUpcoming: {
          Task { await filter.toggleUpcoming() }
        },
        onTapRegion: { filter.beginRegionEdit() },
        onTapFee: { filter.activeSheet = .fee },
        onTapVisitDate: { filter.activeSheet = .visitDate }
      )

      countAndSortRow()
    }
    .background(Asset.Colors.neutralWhite.color)
  }

  // MARK: - private method

  /// 홈 정렬 줄과 같은 스타일. 예) 모집중 128 (건수는 진하게)
  private func countAndSortRow() -> some View {
    HStack(spacing: 4) {
      Text(title)
        .fonts(.bodyMicroMedium)
        .foregroundStyle(Asset.Colors.neutral.color)

      if let totalCount {
        Text("\(totalCount)")
          .fonts(.bodyMicroBold)
          .foregroundStyle(Asset.Colors.neutral.color)
      }

      Spacer()

      Button {
        filter.activeSheet = .sort
      } label: {
        HStack(spacing: 2) {
          Text(filter.selectedSort.title)
            .foregroundStyle(Asset.Colors.neutral.color)
            .fonts(.bodyMiniMedium)

          Asset.Images.updown.image
            .resizable()
            .frame(width: 16, height: 16)
        }
      }
    }
    .padding(.horizontal, 20)
    .padding(.vertical, 12)
  }
}
