//
//  CrewCreateRecruitView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import Router
import UIComponent

/// 크루 만들기 2/3 모집 정보 (E3). 찜한 물건으로 자동 입력한 칸은 파란 바탕과 '자동', 되돌리기.
struct CrewCreateRecruitView<LocationPicker: LocationPickerMapViewable>: View {
  @Environment(\.dismiss) private var dismiss
  @Bindable var modelData: CrewCreateModelData
  let crewUsecases: ReportCrewUsecases
  let addressSearchUsecase: AddressSearchUsecasable
  let onFinish: (CrewCreateResultType) -> Void

  @State private var sheet: CrewCreateRecruitSheetType?
  @State private var isIntroPresented = false
  @State private var regionDraftID: String?
  @State private var districtDraftID: String?
  @FocusState private var focusedField: CrewCreateFieldType?

  var body: some View {
    VStack(spacing: .zero) {
      CrewCreateNavigationBarView(title: L10n.crewCreateTitle, step: 2) {
        dismiss()
      }

      ScrollView(.vertical) {
        VStack(alignment: .leading, spacing: 24) {
          if modelData.prefillBackup != nil {
            autoFilledBanner()
          }
          titleSection()
          regionSection()
          dateSection()
          timeSection()
          recruitStartSection()
          recruitEndSection()
          capacitySection()
          feeSection()
        }
        .padding(.horizontal, 20)
        .padding(.top, 12)
        .padding(.bottom, 24)
      }
      .scrollDismissesKeyboard(.interactively)
      .formFocusNavigation($focusedField, order: [.title, .capacity, .fee])

      CrewBottomButtonBarView {
        CrewButtonView(title: L10n.crewCreateNext, isEnabled: modelData.isRecruitInfoValid) {
          isIntroPresented = true
        }
      }
      .padding(.top, 8)
    }
    .background(Asset.Colors.neutralWhite.color)
    .navigationBarBackButtonHidden()
    .loading(modelData.isLoading)
    .alert(error: $modelData.error)
    .task {
      await modelData.loadRegions()
    }
    .sheet(item: $sheet) { type in
      sheetContent(type)
    }
    .navigationDestination(isPresented: $isIntroPresented) {
      CrewCreateIntroView<LocationPicker>(
        modelData: modelData,
        crewUsecases: crewUsecases,
        addressSearchUsecase: addressSearchUsecase,
        onFinish: onFinish
      )
    }
  }

  // MARK: - private method

  private func autoFilledBanner() -> some View {
    HStack(spacing: 8) {
      Image(systemName: "wand.and.stars")
        .font(.system(size: 14))
        .foregroundStyle(Asset.Colors.primary.color)
      Text(L10n.crewCreateAutoFilled)
        .fonts(.bodyMiniRegular)
        .foregroundStyle(Asset.Colors.neutral.color)
      Spacer(minLength: 0)
      Button {
        modelData.revertPrefill()
      } label: {
        Text(L10n.crewCreateAutoRevert)
          .fonts(.bodyMiniRegular)
          .foregroundStyle(Asset.Colors.primary.color)
      }
    }
    .padding(.horizontal, 16)
    .frame(height: 42)
    .background(Asset.Colors.neutralLight.color)
    .clipShape(RoundedRectangle(cornerRadius: 8))
  }

  private func titleSection() -> some View {
    CrewCreateSectionView(title: L10n.crewCreateFieldTitle) {
      CrewCreateTextFieldView(
        text: Binding(get: { modelData.title }, set: { modelData.editTitle($0) }),
        placeholder: L10n.crewCreateTitlePlaceholder,
        isAuto: modelData.autoFields.contains(.title)
      )
      .formFocusField($focusedField, equals: .title)
    }
  }

  private func regionSection() -> some View {
    CrewCreateSectionView(title: L10n.crewCreateFieldRegion) {
      CrewCreateFieldView(
        text: modelData.region?.displayName,
        placeholder: L10n.crewCreateRegionPlaceholder,
        isAuto: modelData.autoFields.contains(.region)
      ) {
        openRegionSheet()
      }
    }
  }

  private func dateSection() -> some View {
    let suggestion: [String] = {
      guard modelData.autoFields.contains(.scheduleDate), let earliest = modelData.earliestSalesDate else { return [] }
      return [L10n.crewCreateDateSuggested(CrewFormat.shortDate(earliest))]
    }()
    return CrewCreateSectionView(title: L10n.crewCreateFieldDate, helpTexts: suggestion, helpTone: .primary) {
      CrewCreateFieldView(
        text: modelData.scheduleDate.map(CrewFormat.detailDate),
        placeholder: L10n.crewCreateDatePlaceholder,
        icon: Asset.Images.calendar1.image
      ) {
        sheet = .scheduleDate
      }
    }
  }

  private func timeSection() -> some View {
    CrewCreateSectionView(
      title: L10n.crewCreateFieldTime,
      helpTexts: modelData.timeError.map { [$0] } ?? [],
      helpTone: .critical
    ) {
      HStack(spacing: 8) {
        CrewCreateFieldView(text: Self.timeText(modelData.startMinutes), placeholder: "", icon: Image(systemName: "clock")) {
          sheet = .startTime
        }
        Text(verbatim: "~")
          .fonts(.bodyMediumRegular)
          .foregroundStyle(Asset.Colors.neutralSubtler.color)
        CrewCreateFieldView(
          text: Self.timeText(modelData.endMinutes),
          placeholder: "",
          icon: Image(systemName: "clock"),
          isError: modelData.timeError != nil
        ) {
          sheet = .endTime
        }
      }
    }
  }

  private func recruitStartSection() -> some View {
    let isReserved = modelData.recruitStartType == .reserved
    let reserveError = isReserved && modelData.recruitStartDate != nil ? modelData.reserveError : nil
    return CrewCreateSectionView(
      title: L10n.crewCreateFieldRecruitStart,
      helpTexts: [reserveError ?? L10n.crewCreateRecruitReserveHelp],
      helpTone: reserveError == nil ? .normal : .critical
    ) {
      VStack(spacing: 8) {
        CrewRecruitStartOptionView(selected: modelData.recruitStartType) { type in
          modelData.recruitStartType = type
        }
        if isReserved {
          CrewCreateFieldView(
            text: modelData.recruitStartAt.map(CrewFormat.detailDateTime),
            placeholder: L10n.crewCreateRecruitStartPlaceholder,
            icon: Asset.Images.calendar1.image,
            isError: reserveError != nil
          ) {
            sheet = .recruitStartDate
          }
        }
      }
    }
  }

  private func recruitEndSection() -> some View {
    let error = modelData.recruitError
    return CrewCreateSectionView(
      title: L10n.crewCreateFieldRecruitEnd,
      // 쉼표가 든 안내라 두 키를 이어 붙인다.
      helpTexts: error.map { [$0] } ?? [L10n.crewCreateRecruitEndHelpPeriod + ",", L10n.crewCreateRecruitEndHelpBefore],
      helpTone: error == nil ? .normal : .critical
    ) {
      CrewCreateFieldView(
        text: modelData.recruitDeadline.map(CrewFormat.deadline),
        placeholder: L10n.crewCreateDatePlaceholder,
        icon: Asset.Images.calendar1.image,
        isError: error != nil
      ) {
        sheet = .recruitEndDate
      }
    }
  }

  private func capacitySection() -> some View {
    CrewCreateSectionView(
      title: L10n.crewCreateFieldCapacity,
      helpTexts: modelData.requiredParticipants.map { [L10n.crewCreateCapacityHelp($0)] } ?? []
    ) {
      CrewCreateTextFieldView(
        text: Binding(get: { modelData.capacityText }, set: { modelData.updateCapacity($0) }),
        placeholder: "0",
        unit: L10n.crewCreateUnitPeople,
        isNumeric: true,
        identifier: "crewCreateCapacity"
      )
      .formFocusField($focusedField, equals: .capacity)
    }
  }

  private func feeSection() -> some View {
    CrewCreateSectionView(
      title: L10n.crewCreateFieldFee,
      helpTexts: [L10n.crewCreateFeeHelpFree + ",", L10n.crewCreateFeeHelpConfirm]
    ) {
      CrewCreateTextFieldView(
        text: Binding(
          get: { Int(modelData.feeText).map(CrewFormat.decimal) ?? "" },
          set: { modelData.updateFee($0) }
        ),
        placeholder: "0",
        unit: L10n.crewCreateUnitWon,
        isNumeric: true,
        identifier: "crewCreateFee"
      )
      .formFocusField($focusedField, equals: .fee)
    }
  }

  @ViewBuilder
  private func sheetContent(_ type: CrewCreateRecruitSheetType) -> some View {
    let calendar = CrewFormat.calendar
    let today = calendar.startOfDay(for: Date())
    let day: (Int) -> Date = { calendar.date(byAdding: .day, value: $0, to: today) ?? today }
    switch type {
    case .region:
      RegionSelectSheetView(
        regions: modelData.regions.map(\.selectItem),
        selectedRegionID: regionDraftID,
        selectedDistrictID: districtDraftID,
        onSelectRegion: { item in
          regionDraftID = item.id
          districtDraftID = nil
        },
        onSelectDistrict: { item in
          districtDraftID = item.id
        },
        onApply: {
          if let regionDraftID {
            modelData.selectRegion(regionID: regionDraftID, districtID: districtDraftID)
          }
          sheet = nil
        }
      )
    case .scheduleDate:
      CrewDatePickerSheetView(initialDate: modelData.scheduleDate, range: day(1)...day(365)) { date in
        modelData.selectScheduleDate(date)
        sheet = nil
      }
    case .startTime:
      CrewTimePickerSheetView(minutes: modelData.startMinutes) { minutes in
        modelData.selectTime(start: minutes, end: modelData.endMinutes)
        sheet = nil
      }
    case .endTime:
      CrewTimePickerSheetView(minutes: modelData.endMinutes) { minutes in
        modelData.selectTime(start: modelData.startMinutes, end: minutes)
        sheet = nil
      }
    case .recruitStartDate:
      CrewDatePickerSheetView(initialDate: modelData.recruitStartDate, range: day(1)...day(30)) { date in
        modelData.selectRecruitStartDate(date)
        sheet = nil
      }
    case .recruitEndDate:
      CrewDatePickerSheetView(initialDate: modelData.recruitEndDate, range: day(0)...day(365)) { date in
        modelData.selectRecruitEndDate(date)
        sheet = nil
      }
    }
  }

  /// 지금 지역을 시트에 미리 골라 둔다.
  private func openRegionSheet() {
    let current = modelData.region
    let region = modelData.regions.first { $0.displayName == current?.province }
    regionDraftID = region?.id
    districtDraftID = region?.districts.first { $0.displayName == current?.city }?.id
    sheet = .region
  }

  private static func timeText(_ minutes: Int) -> String {
    String(format: "%02d:%02d", minutes / 60, minutes % 60)
  }
}
