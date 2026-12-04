//
//  CrewCreateTargetView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import Router
import UIComponent

/// 크루 만들기 1/3 대상 물건 (E1). 찜한 물건 불러오기, 물건 검색, 길게 눌러 순서 바꾸기, 그 밖의 임장 대상.
/// 2/3, 3/3 은 같은 입력 상태를 받아 이 화면 위에 쌓인다.
struct CrewCreateTargetView<LocationPicker: LocationPickerMapViewable>: View {
  @EnvironmentObject private var coordinator: NavigationCoordinator<FeatureRoute>
  @State private var modelData: CrewCreateModelData
  @State private var isInterestPresented = false
  @State private var isSearchPresented = false
  @State private var isRecruitPresented = false
  @FocusState private var focusedField: CrewCreateFieldType?

  private let crewUsecases: ReportCrewUsecases
  private let addressSearchUsecase: AddressSearchUsecasable

  init(
    scheduleID: Int?,
    crewUsecases: ReportCrewUsecases,
    crewScheduleUsecase: CrewScheduleUsecasable,
    auctionSearchFilterUsecase: AuctionSearchFilterUsecasable,
    addressSearchUsecase: AddressSearchUsecasable
  ) {
    _modelData = State(
      initialValue: CrewCreateModelData(
        scheduleID: scheduleID,
        operationUsecase: crewUsecases.operation,
        introTemplateUsecase: crewUsecases.introTemplate,
        crewScheduleUsecase: crewScheduleUsecase,
        auctionSearchFilterUsecase: auctionSearchFilterUsecase
      )
    )
    self.crewUsecases = crewUsecases
    self.addressSearchUsecase = addressSearchUsecase
  }

  var body: some View {
    VStack(spacing: .zero) {
      CrewCreateNavigationBarView(title: L10n.crewCreateTitle, step: 1, onBack: back)

      List {
        targetHeader()
          .crewCreateListRow(top: 12, bottom: 0)

        if !modelData.properties.isEmpty {
          selectedHeader()
            .crewCreateListRow(top: 36, bottom: 0)

          ForEach(Array(modelData.properties.enumerated()), id: \.element.id) { index, item in
            propertyRow(item)
              .crewCreateListRow(top: index == 0 ? 12 : 16, bottom: 16)
          }
          .onMove { source, destination in
            modelData.moveProperties(from: source, to: destination)
          }
        }

        Rectangle()
          .fill(Asset.Colors.neutralWeak.color)
          .frame(height: 10)
          .crewCreateListRow(top: modelData.properties.isEmpty ? 32 : 8, bottom: 0, horizontal: 0)

        targetNoteSection()
          .crewCreateListRow(top: 24, bottom: 24)
      }
      .listStyle(.plain)
      .scrollContentBackground(.hidden)
      .scrollDismissesKeyboard(.interactively)
      .environment(\.defaultMinListRowHeight, 0)
      .formFocusNavigation($focusedField, order: [.targetNote])

      CrewBottomButtonBarView {
        CrewButtonView(title: L10n.crewCreateNext, isEnabled: modelData.canProceedFromTarget) {
          Task {
            await modelData.prepareRecruitInfo()
            isRecruitPresented = true
          }
        }
      }
      .padding(.top, 8)
    }
    .background(Asset.Colors.neutralWhite.color)
    .navigationBarBackButtonHidden()
    .loading(modelData.isLoading)
    .alert(error: $modelData.error)
    .task {
      await modelData.onAppear()
    }
    .navigationDestination(isPresented: $isInterestPresented) {
      CrewInterestPickerView(
        lockedIDs: modelData.properties.map(\.id),
        interestUsecase: crewUsecases.interest
      ) { items in
        modelData.addProperties(items)
      }
    }
    .navigationDestination(isPresented: $isSearchPresented) {
      CrewPropertySearchView(
        lockedIDs: modelData.properties.map(\.id),
        auctionListUsecase: crewUsecases.auctionList
      ) { items in
        modelData.addProperties(items)
      }
    }
    .navigationDestination(isPresented: $isRecruitPresented) {
      CrewCreateRecruitView<LocationPicker>(
        modelData: modelData,
        crewUsecases: crewUsecases,
        addressSearchUsecase: addressSearchUsecase,
        onFinish: finish
      )
    }
  }

  // MARK: - private method

  private func targetHeader() -> some View {
    VStack(alignment: .leading, spacing: 12) {
      HStack {
        Text(L10n.crewCreateTarget)
          .fonts(.bodyMiniBold)
          .foregroundStyle(Asset.Colors.neutral.color)
        Spacer(minLength: 0)
        Text(L10n.crewCreateTargetMax)
          .fonts(.bodyMiniRegular)
          .foregroundStyle(Asset.Colors.neutralSubtler.color)
      }

      HStack(spacing: 8) {
        pickerButton(title: L10n.crewCreateLoadInterest, icon: Image(systemName: "heart")) {
          openPicker { isInterestPresented = true }
        }
        pickerButton(title: L10n.crewCreateSearchProperty, icon: Asset.Images.search.image) {
          openPicker { isSearchPresented = true }
        }
      }
    }
  }

  private func pickerButton(title: String, icon: Image, action: @escaping () -> Void) -> some View {
    Button(action: action) {
      HStack(spacing: 6) {
        icon
          .renderingMode(.template)
          .resizable()
          .scaledToFit()
          .frame(width: 16, height: 16)
        Text(title)
          .fonts(.bodySmallRegular)
          .lineLimit(1)
      }
      .foregroundStyle(Asset.Colors.neutral.color)
      .frame(maxWidth: .infinity, minHeight: 44)
      .overlay {
        RoundedRectangle(cornerRadius: 8)
          .stroke(Asset.Colors.neutralMuted.color, lineWidth: 1)
      }
      .contentShape(Rectangle())
    }
    .buttonStyle(.borderless)
  }

  private func selectedHeader() -> some View {
    HStack(spacing: 4) {
      Text(L10n.crewCreateSelected)
        .fonts(.bodyMicroRegular)
        .foregroundStyle(Asset.Colors.neutral.color)
      Text(verbatim: "\(modelData.properties.count)")
        .fonts(.bodyMicroBold)
        .foregroundStyle(Asset.Colors.neutral.color)

      Spacer(minLength: 0)

      Text(L10n.crewCreateReorderHint)
        .fonts(.bodyMicroRegular)
        .foregroundStyle(Asset.Colors.neutralSubtler.color)
    }
  }

  private func propertyRow(_ item: CrewCreatePropertyItem) -> some View {
    CrewCreatePropertyCardView(item: item) {
      Button {
        modelData.removeProperty(item.id)
      } label: {
        Asset.Images.close.image
          .renderingMode(.template)
          .resizable()
          .frame(width: 16, height: 16)
          .foregroundStyle(Asset.Colors.neutralSubtle.color)
          .frame(width: 28, height: 28, alignment: .topTrailing)
          .contentShape(Rectangle())
      }
      .buttonStyle(.borderless)
      .accessibilityIdentifier("crewCreateRemove_\(item.id)")
    } bottomAccessory: {
      Asset.Images.listThreeLine.image
        .renderingMode(.template)
        .resizable()
        .scaledToFit()
        .frame(width: 16, height: 16)
        .foregroundStyle(Asset.Colors.neutralSubtle.color)
    }
  }

  private func targetNoteSection() -> some View {
    CrewCreateSectionView(
      title: L10n.crewCreateTargetNote,
      isOptional: true,
      helpTexts: [L10n.crewCreateTargetNoteHelpDirect, L10n.crewCreateTargetNoteHelpOnly]
    ) {
      CrewCreateTextAreaView(
        text: Binding(get: { modelData.targetNote }, set: { modelData.updateTargetNote($0) }),
        placeholder: L10n.crewCreateTargetNotePlaceholder,
        maxLength: CrewCreateModelData.targetNoteMaxLength,
        height: 94
      )
      .formFocusField($focusedField, equals: .targetNote)
    }
  }

  /// 10개가 찼으면 고르기 화면을 열지 않고 안내한다.
  private func openPicker(_ open: () -> Void) {
    guard modelData.properties.count < CrewCreateModelData.maxPropertyCount else {
      MercuryToast.shared.present(title: L10n.crewCreateTargetLimit, toastType: .urgent)
      return
    }
    open()
  }

  /// 입력한 게 있으면 그만둘지 묻는다.
  private func back() {
    guard modelData.hasInput else {
      coordinator.pop()
      return
    }
    MercuryAlert.shared.present(
      type: .cancallable(
        information: AlertCancellableInformation(
          title: L10n.crewCreateExitTitle,
          description: L10n.crewCreateExitDesc,
          confirmButtonTitle: L10n.crewCreateExitConfirm,
          cancelButtonTitle: L10n.commonCancel,
          onConfirm: { coordinator.pop() },
          onCancel: { }
        )
      )
    )
  }

  /// 3/3 에서 마치면 크루 만들기 화면을 모두 닫는다. 모집을 시작했으면 그 크루의 모집 관리(E6-1)로 간다.
  /// 임시저장은 작성 중 크루를 이어서 쓰는 크루장 센터(D4)로 간다. 센터에서 왔으면 닫기만 하고, 탭 배너(D3) 등에서 왔으면 센터를 연다.
  private func finish(_ result: CrewCreateResultType) {
    let leaderCenter = FeatureRoute.report(ReportRoute(route: .crewLeaderCenter))
    // pop 은 다음 실행 주기에 반영되므로 닫기 전에 아래 화면을 본다.
    let isFromLeaderCenter = coordinator.rootStack.dropLast().last == leaderCenter
    coordinator.pop()
    switch result {
    case .draftSaved:
      guard !isFromLeaderCenter else { return }
      coordinator.push(leaderCenter)
    case .published(let scheduleID):
      coordinator.push(.report(ReportRoute(route: .crewManage(scheduleID: scheduleID))))
    }
  }
}
