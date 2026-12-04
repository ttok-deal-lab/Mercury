//
//  CrewPostEditView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import AppFoundation
import Domain
import Router
import UIComponent

/// 모집 글 수정 (E6-6). 크루 만들기(E3, E4)와 같은 입력 칸을 쓰고, 모집 중에는 제목·지역·정원·참가비가 잠긴다.
/// 저장하면 크루원에게 알림과 자동 공지가 가고, 임장 전날 0시부터는 잠금 팝업(E6-3)을 띄운다.
struct CrewPostEditView<LocationPicker: LocationPickerMapViewable>: View {
  @EnvironmentObject private var coordinator: NavigationCoordinator<FeatureRoute>
  @State private var modelData: CrewPostEditModelData
  @State private var sheet: CrewCreateRecruitSheetType?
  @State private var isPlaceSearchPresented = false
  @State private var regionDraftID: String?
  @State private var districtDraftID: String?
  @FocusState private var focusedField: CrewCreateFieldType?

  private let addressSearchUsecase: AddressSearchUsecasable

  init(
    scheduleID: Int,
    crewScheduleUsecase: CrewScheduleUsecasable,
    operationUsecase: CrewOperationUsecasable,
    auctionSearchFilterUsecase: AuctionSearchFilterUsecasable,
    addressSearchUsecase: AddressSearchUsecasable
  ) {
    self.modelData = CrewPostEditModelData(
      scheduleID: scheduleID,
      crewScheduleUsecase: crewScheduleUsecase,
      operationUsecase: operationUsecase,
      auctionSearchFilterUsecase: auctionSearchFilterUsecase
    )
    self.addressSearchUsecase = addressSearchUsecase
  }

  var body: some View {
    VStack(spacing: .zero) {
      CrewCreateNavigationBarView(title: L10n.crewActionEditPost) {
        coordinator.pop()
      }

      if modelData.schedule != nil {
        ScrollView(.vertical) {
          VStack(alignment: .leading, spacing: 24) {
            guideBox()
            titleSection()
            regionSection()
            dateSection()
            timeSection()
            meetingPlaceSection()
            noticeSection()
            capacitySection()
            feeSection()
          }
          .padding(.horizontal, 20)
          .padding(.top, 16)
          .padding(.bottom, 24)
        }
        .scrollDismissesKeyboard(.interactively)
        .formFocusNavigation($focusedField, order: focusOrder)

        CrewBottomButtonBarView {
          CrewButtonView(title: L10n.crewCommonSave, isEnabled: modelData.canSave) {
            Task {
              if await modelData.save() {
                coordinator.pop()
              }
            }
          }
        }
      } else {
        Spacer(minLength: 0)
      }
    }
    .background(Asset.Colors.neutralWhite.color)
    .navigationBarBackButtonHidden()
    .loading(modelData.isLoading)
    .alert(error: $modelData.error) {
      if modelData.schedule == nil {
        coordinator.pop()
      }
    }
    .task {
      await modelData.onAppear()
    }
    .sheet(item: $sheet) { type in
      sheetContent(type)
    }
    .navigationDestination(isPresented: $isPlaceSearchPresented) {
      PlaceSearchView<LocationPicker>(
        addressSearchUsecase: addressSearchUsecase,
        serviceRegionName: modelData.region?.province,
        initialPlace: modelData.meetingAddress
      ) { place in
        modelData.selectMeetingPlace(place)
        isPlaceSearchPresented = false
      }
    }
  }

  // MARK: - private method

  private var focusOrder: [CrewCreateFieldType] {
    modelData.isContentEditable ? [.title, .meetingPlace, .notice, .capacity, .fee] : [.meetingPlace, .notice]
  }

  /// 모집 중: '임장일, 모임 장소,\n준비사항만 수정할 수 있어요.' + '저장하면 크루원에게 알림이 가고,\n임장 전날 0시부터는 수정할 수 없어요.'
  /// (쉼표가 든 문구라 키를 이어 붙인다) 모집예정: 모든 항목을 고칠 수 있다는 안내 + 잠금 안내
  private func guideBox() -> some View {
    let scope = modelData.isContentEditable
      ? L10n.crewPostEditGuideAll
      : [L10n.crewCreateFieldDate, L10n.crewCreateFieldMeetingPlace].joined(separator: ", ") + ",\n" + L10n.crewPostEditGuideScope
    return HStack(alignment: .top, spacing: 8) {
      Image(systemName: "lock")
        .font(.system(size: 12))
        .foregroundStyle(Asset.Colors.neutralSubtle.color)
        .frame(width: 16, height: 18)

      VStack(alignment: .leading, spacing: 4) {
        guideText(scope)
        guideText(L10n.crewPostEditGuideNotify + ",\n" + L10n.crewPostEditGuideLock)
      }

      Spacer(minLength: 0)
    }
    .padding(.leading, 18)
    .padding(.trailing, 16)
    .padding(.vertical, 12)
    .background(Asset.Colors.neutralLight.color)
    .clipShape(RoundedRectangle(cornerRadius: 8))
  }

  private func guideText(_ text: String) -> some View {
    Text(text)
      .fonts(.bodyMiniRegular)
      .foregroundStyle(Asset.Colors.neutralSubtler.color)
      .fixedSize(horizontal: false, vertical: true)
  }

  @ViewBuilder
  private func titleSection() -> some View {
    CrewCreateSectionView(title: L10n.crewCreateFieldTitle) {
      if modelData.isContentEditable {
        CrewCreateTextFieldView(
          text: Binding(get: { modelData.title }, set: { modelData.editTitle($0) }),
          placeholder: L10n.crewCreateTitlePlaceholder
        )
        .formFocusField($focusedField, equals: .title)
      } else {
        CrewCreateFieldView(text: modelData.title, placeholder: "", isLocked: true)
      }
    }
  }

  private func regionSection() -> some View {
    CrewCreateSectionView(title: L10n.crewCreateFieldRegion) {
      CrewCreateFieldView(
        text: modelData.region?.displayName,
        placeholder: L10n.crewCreateRegionPlaceholder,
        isLocked: !modelData.isContentEditable
      ) {
        openRegionSheet()
      }
    }
  }

  private func dateSection() -> some View {
    CrewCreateSectionView(
      title: L10n.crewCreateFieldDate,
      helpTexts: modelData.dateError.map { [$0] } ?? [],
      helpTone: .critical
    ) {
      CrewCreateFieldView(
        text: modelData.scheduleDate.map(CrewFormat.detailDate),
        placeholder: L10n.crewCreateDatePlaceholder,
        icon: Asset.Images.calendar1.image,
        isError: modelData.dateError != nil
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
        CrewCreateFieldView(text: Self.timeText(modelData.startMinutes), placeholder: "") {
          sheet = .startTime
        }
        Text(verbatim: "~")
          .fonts(.bodyMediumRegular)
          .foregroundStyle(Asset.Colors.neutralSubtler.color)
        CrewCreateFieldView(
          text: Self.timeText(modelData.endMinutes),
          placeholder: "",
          isError: modelData.timeError != nil
        ) {
          sheet = .endTime
        }
      }
    }
  }

  private func meetingPlaceSection() -> some View {
    let address = modelData.meetingAddressText
    let showsAddress = address != nil && address != modelData.meetingPlace
    return CrewCreateSectionView(
      title: L10n.crewCreateFieldMeetingPlace,
      helpTexts: showsAddress ? [address ?? ""] : []
    ) {
      CrewCreateTextFieldView(
        text: $modelData.meetingPlace,
        placeholder: L10n.crewCreateMeetingPlacePlaceholder,
        icon: Image(systemName: "mappin.and.ellipse")
      ) {
        isPlaceSearchPresented = true
      }
      .formFocusField($focusedField, equals: .meetingPlace)
    }
  }

  private func noticeSection() -> some View {
    CrewCreateSectionView(title: L10n.crewCreateFieldNotice, isOptional: true) {
      CrewCreateTextAreaView(
        text: Binding(get: { modelData.operationNotice }, set: { modelData.updateNotice($0) }),
        placeholder: L10n.crewCreateNoticePlaceholder,
        height: 96
      )
      .formFocusField($focusedField, equals: .notice)
    }
  }

  @ViewBuilder
  private func capacitySection() -> some View {
    CrewCreateSectionView(title: L10n.crewCreateFieldCapacity) {
      if modelData.isContentEditable {
        CrewCreateTextFieldView(
          text: Binding(get: { modelData.capacityText }, set: { modelData.updateCapacity($0) }),
          placeholder: "0",
          unit: L10n.crewCreateUnitPeople,
          isNumeric: true,
          identifier: "crewPostEditCapacity"
        )
        .formFocusField($focusedField, equals: .capacity)
      } else {
        CrewCreateFieldView(text: Int(modelData.capacityText).map(CrewFormat.people), placeholder: "", isLocked: true)
      }
    }
  }

  @ViewBuilder
  private func feeSection() -> some View {
    CrewCreateSectionView(title: L10n.crewCreateFieldFee) {
      if modelData.isContentEditable {
        CrewCreateTextFieldView(
          text: Binding(
            get: { Int(modelData.feeText).map(CrewFormat.decimal) ?? "" },
            set: { modelData.updateFee($0) }
          ),
          placeholder: "0",
          unit: L10n.crewCreateUnitWon,
          isNumeric: true,
          identifier: "crewPostEditFee"
        )
        .formFocusField($focusedField, equals: .fee)
      } else {
        CrewCreateFieldView(text: Int(modelData.feeText).map(CrewFormat.won), placeholder: "", isLocked: true)
      }
    }
  }

  @ViewBuilder
  private func sheetContent(_ type: CrewCreateRecruitSheetType) -> some View {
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
      CrewDatePickerSheetView(initialDate: modelData.scheduleDate, range: modelData.dateRange) { date in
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
    case .recruitStartDate, .recruitEndDate:
      // 모집 기간은 이 화면에서 고치지 않는다.
      EmptyView()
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
