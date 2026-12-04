//
//  CrewCreateIntroView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import Router
import UIComponent

/// 크루 만들기 3/3 소개 작성 (E4). 크루장 소개(대표 템플릿 기본, 불러오기), 크루 소개(물건 요약 자동), 분석할 내용,
/// 모임 장소, 준비사항, 임시저장과 모집 시작하기.
struct CrewCreateIntroView<LocationPicker: LocationPickerMapViewable>: View {
  @Environment(\.dismiss) private var dismiss
  @Bindable var modelData: CrewCreateModelData
  let crewUsecases: ReportCrewUsecases
  let addressSearchUsecase: AddressSearchUsecasable
  let onFinish: (CrewCreateResultType) -> Void

  @State private var isIntroPickerPresented = false
  @State private var isPlaceSearchPresented = false
  @FocusState private var focusedField: CrewCreateFieldType?

  var body: some View {
    VStack(spacing: .zero) {
      CrewCreateNavigationBarView(title: L10n.crewCreateTitle, step: 3) {
        dismiss()
      }

      ScrollView(.vertical) {
        VStack(alignment: .leading, spacing: 24) {
          leaderIntroSection()
          descriptionSection()
          analysisSection()
          meetingPlaceSection()
          noticeSection()
        }
        .padding(.horizontal, 20)
        .padding(.top, 12)
        .padding(.bottom, 24)
      }
      .scrollDismissesKeyboard(.interactively)
      .formFocusNavigation($focusedField, order: [.description, .meetingPlace, .notice])

      CrewBottomButtonBarView {
        CrewButtonView(title: L10n.crewCreateSaveDraft, style: .secondary, isEnabled: modelData.isRecruitInfoValid) {
          Task {
            if await modelData.saveDraft() {
              onFinish(.draftSaved)
            }
          }
        }
        CrewButtonView(title: L10n.crewCreatePublish, isEnabled: modelData.canPublish) {
          Task {
            if let scheduleID = await modelData.publish() {
              onFinish(.published(scheduleID: scheduleID))
            }
          }
        }
      }
      .padding(.top, 8)
    }
    .background(Asset.Colors.neutralWhite.color)
    .navigationBarBackButtonHidden()
    .loading(modelData.isLoading)
    .alert(error: $modelData.error)
    .sheet(isPresented: $isIntroPickerPresented) {
      CrewIntroPickerSheetView(
        introTemplateUsecase: crewUsecases.introTemplate,
        selected: modelData.leaderIntro
      ) { intro in
        modelData.leaderIntro = intro
      }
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

  private func leaderIntroSection() -> some View {
    CrewCreateSectionView(
      title: L10n.crewCreateFieldLeaderIntro,
      actionTitle: L10n.crewCreateLoadTemplate,
      action: { isIntroPickerPresented = true }
    ) {
      if let intro = modelData.leaderIntro {
        CrewIntroTemplateCardView(
          title: intro.title,
          content: intro.content,
          isRepresentative: intro.isRepresentative,
          contentLineLimit: 3
        ) {
          EmptyView()
        }
      } else {
        Text(L10n.crewCreateLeaderIntroEmpty)
          .fonts(.bodyMiniRegular)
          .foregroundStyle(Asset.Colors.neutralSubtler.color)
          .frame(maxWidth: .infinity, minHeight: 80)
          .background(Asset.Colors.neutralLight.color)
          .clipShape(RoundedRectangle(cornerRadius: 8))
      }
    }
  }

  private func descriptionSection() -> some View {
    CrewCreateSectionView(
      title: L10n.crewCreateFieldDescription,
      actionTitle: modelData.canReinsertSummary ? L10n.crewCreateReinsertSummary : nil,
      action: { Task { await modelData.reinsertSummary() } }
    ) {
      CrewCreateTextAreaView(
        text: Binding(get: { modelData.description }, set: { modelData.editDescription($0) }),
        placeholder: L10n.crewCreateDescriptionPlaceholder,
        maxLength: CrewCreateModelData.descriptionMaxLength,
        isAuto: modelData.autoFields.contains(.description),
        height: 205
      )
      .formFocusField($focusedField, equals: .description)
    }
  }

  private func analysisSection() -> some View {
    CrewCreateSectionView(title: L10n.crewCreateFieldAnalysis) {
      CrewAnalysisTopicChipsView(selected: modelData.analysisTopics) { topic in
        modelData.toggleAnalysisTopic(topic)
      }
    }
  }

  private func meetingPlaceSection() -> some View {
    let address = modelData.meetingAddress.map { $0.roadAddress ?? $0.jibunAddress ?? $0.displayAddress }
    let showsAddress = address != nil && address != modelData.meetingPlace
    return CrewCreateSectionView(
      title: L10n.crewCreateFieldMeetingPlace,
      helpTexts: (showsAddress ? [address ?? ""] : []) + [L10n.crewCreatePrivateHelp]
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
    CrewCreateSectionView(
      title: L10n.crewCreateFieldNotice,
      isOptional: true,
      helpTexts: [L10n.crewCreatePrivateHelp]
    ) {
      CrewCreateTextAreaView(
        text: Binding(get: { modelData.operationNotice }, set: { modelData.updateNotice($0) }),
        placeholder: L10n.crewCreateNoticePlaceholder,
        height: 96
      )
      .formFocusField($focusedField, equals: .notice)
    }
  }
}
