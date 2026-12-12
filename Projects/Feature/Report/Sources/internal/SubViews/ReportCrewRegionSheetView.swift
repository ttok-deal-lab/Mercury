//
//  ReportCrewRegionSheetView.swift
//  Report
//
//  Created by 최수훈 on 10/25/26.
//

import SwiftUI

import UIComponent

/// 지역 다중 선택 시트. 왼쪽은 시·도(맨 위 전국), 오른쪽은 고른 시·도의 전체 + 시·군·구.
struct ReportCrewRegionSheetView: View {

  let regions: [RegionSelectItem]
  /// 왼쪽에서 보고 있는 시·도. nil 이면 전국.
  let focusedRegionID: String?
  let selections: [ReportCrewRegionSelection]
  let applyTitle: String
  let onFocusRegion: (String?) -> Void
  let onToggle: (ReportCrewRegionSelection) -> Void
  let onReset: () -> Void
  let onApply: () -> Void

  private static let nationwideID = "nationwide"
  /// 서버 지역 목록(search/filters)에서 시·도 전체를 뜻하는 시·군·구 코드. 이름은 '전체'.
  private static let wholeProvinceDistrictCode = "UNKNOWN"

  private var focusedRegion: RegionSelectItem? {
    regions.first { $0.id == focusedRegionID }
  }

  var body: some View {
    VStack(alignment: .leading, spacing: .zero) {
      ReportCrewSheetHeaderView(title: L10n.searchFilterLocation, onReset: onReset)

      HStack(alignment: .top, spacing: .zero) {
        ScrollView(.vertical) {
          RegionSelectColumnView(
            items: [RegionSelectItem(id: Self.nationwideID, title: L10n.reportCrewListRegionNationwide)] + regions,
            selectedID: focusedRegionID ?? Self.nationwideID
          ) { item in
            onFocusRegion(item.id == Self.nationwideID ? nil : item.id)
          }
        }
        .frame(maxWidth: .infinity)

        Rectangle()
          .fill(Asset.Colors.gray150.color)
          .frame(width: 1)

        ScrollView(.vertical) {
          if let focusedRegion {
            districtColumn(focusedRegion)
          }
        }
        .frame(maxWidth: .infinity)
      }

      if !selections.isEmpty {
        selectionChips()
      }

      MercuryButton(applyTitle) {
        onApply()
      }
      .padding(.horizontal, 20)
      .padding(.vertical, 16)
    }
    .padding(.top, 24)
    .presentationDetents([.large])
    .presentationDragIndicator(.visible)
  }

  // MARK: - private method

  private func districtColumn(_ region: RegionSelectItem) -> some View {
    // 지역 데이터에는 시·도 전체가 `UNKNOWN` 시·군·구('전체')로 들어 있다. 이 행은 시·도 전체 선택으로 바꾸고, 없으면 직접 붙인다.
    let wholeChild = region.children.first { $0.id == Self.wholeProvinceDistrictCode }
    let wholeRegion = ReportCrewRegionSelection(
      provinceID: region.id,
      provinceName: region.title,
      districtID: nil,
      districtName: nil
    )
    let districts = region.children
      .filter { $0.id != wholeChild?.id }
      .map {
        ReportCrewRegionSelection(provinceID: region.id, provinceName: region.title, districtID: $0.id, districtName: $0.title)
      }
    return VStack(spacing: .zero) {
      districtRow(wholeChild?.title ?? L10n.reportCrewListRegionAll, selection: wholeRegion)

      ForEach(districts) { selection in
        districtRow(selection.districtName ?? "", selection: selection)
      }
    }
  }

  private func districtRow(_ title: String, selection: ReportCrewRegionSelection) -> some View {
    let isSelected = selections.contains(selection)
    return Button {
      onToggle(selection)
    } label: {
      HStack(spacing: .zero) {
        Text(title)
          .fonts(.bodyLargeMedium)
          .foregroundStyle(isSelected ? Asset.Colors.primary.color : Asset.Colors.neutral.color)

        Spacer()

        ReportCrewCheckIconView(isSelected: isSelected)
      }
      .padding(.horizontal, 20)
      .frame(height: 48)
      .contentShape(Rectangle())
    }
  }

  private func selectionChips() -> some View {
    ScrollView(.horizontal, showsIndicators: false) {
      HStack(spacing: 8) {
        ForEach(selections) { selection in
          Button {
            onToggle(selection)
          } label: {
            HStack(spacing: 4) {
              Text(selection.chipName)
                .fonts(.bodySmallMedium)

              Asset.Images.close.image
                .renderingMode(.template)
                .resizable()
                .frame(width: 12, height: 12)
            }
            .foregroundStyle(Asset.Colors.neutral.color)
            .padding(.horizontal, 12)
            .frame(height: 32)
            .overlay {
              Capsule()
                .stroke(Asset.Colors.gray100BorderDefault.color, lineWidth: 1)
            }
          }
        }
      }
      .padding(.horizontal, 20)
      .padding(.vertical, 1)
    }
    .padding(.top, 12)
  }
}
