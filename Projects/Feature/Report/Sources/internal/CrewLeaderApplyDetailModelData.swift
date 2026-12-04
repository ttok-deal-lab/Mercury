//
//  CrewLeaderApplyDetailModelData.swift
//  Report
//
//  Created by 최수훈 on 10/9/26.
//

import Foundation
import UniformTypeIdentifiers

import AppFoundation
import Domain
import UIComponent

/// 크루장 신청 (D2) 과 프로필 수정 (D7). 피그마 v10, API 5판
// 비동기 메서드가 메인 스레드 밖에서 상태를 바꾸면 화면 갱신이 빠질 수 있어 메인 액터에 묶는다.
@MainActor
@Observable
final class CrewLeaderApplyDetailModelData {
  // MARK: - internal property
  let mode: CrewLeaderFormModeType
  var profileImageData: Data?
  /// 프로필 수정: 이미 올린 이미지, 포트폴리오 이름, 대표 소개 템플릿
  var existingProfileImageURL: URL?
  var existingPortfolioFileName: String?
  var representativeTemplate: CrewIntroTemplate?
  var leaderName: String = ""
  /// 활동 지역 (시·도 전체 또는 시·군·구)
  var regionSelections: [ReportCrewRegionSelection] = []
  var introduction: String = ""
  var links: [CrewLeaderLinkInput] = [CrewLeaderLinkInput()]
  var contact: String = ""
  /// 투자 경력(년). 숫자만 보관한다.
  var career: String = ""
  var certification: String = ""
  var portfolioURL: URL?
  var isLoading: Bool = false
  var error: Error?

  // 지역 시트
  var isRegionSheetPresented = false
  var regions: [Region] = []
  var regionDraft: [ReportCrewRegionSelection] = []
  var focusedRegionID: String?

  static let introMaxLength = 1_000

  /// 필수: 크루장 이름, 활동 지역, SNS 링크 1개 이상(형식이 맞는), 연락처
  var isSubmittable: Bool {
    !leaderName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
      && !regionSelections.isEmpty
      && !filledLinks.isEmpty
      && invalidLinkIDs.isEmpty
      && !contact.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
  }

  /// 주소를 적었는데 형식이 틀린 줄. 비어 있는 줄은 보내지 않을 뿐 틀린 것은 아니다.
  var invalidLinkIDs: Set<CrewLeaderLinkInput.ID> {
    Set(links.filter { !$0.trimmedURL.isEmpty && !CrewLeaderUsecase.isValidLink(snsLink($0)) }.map(\.id))
  }

  // MARK: - private property
  private let crewLeaderUsecase: CrewLeaderUsecasable
  private let auctionSearchFilterUsecase: AuctionSearchFilterUsecasable
  private let introTemplateUsecase: CrewIntroTemplateUsecasable?
  @ObservationIgnored private var hasLoaded = false

  private var filledLinks: [CrewLeaderLinkInput] {
    links.filter { !$0.trimmedURL.isEmpty }
  }

  // MARK: - life cycle
  init(
    mode: CrewLeaderFormModeType = .apply,
    crewLeaderUsecase: CrewLeaderUsecasable,
    auctionSearchFilterUsecase: AuctionSearchFilterUsecasable,
    introTemplateUsecase: CrewIntroTemplateUsecasable? = nil
  ) {
    self.mode = mode
    self.crewLeaderUsecase = crewLeaderUsecase
    self.auctionSearchFilterUsecase = auctionSearchFilterUsecase
    self.introTemplateUsecase = introTemplateUsecase
  }

  // MARK: - internal method

  /// 프로필 수정이면 지금 값으로 채운다. 대표 소개 템플릿은 돌아올 때마다 다시 받는다 (D5 에서 고치고 돌아옴).
  func onAppear() async {
    guard mode == .edit else { return }
    if let introTemplateUsecase {
      representativeTemplate = try? await introTemplateUsecase.fetchTemplates().templates.first(where: \.isRepresentative)
    }
    guard !hasLoaded else { return }
    isLoading = true
    defer { isLoading = false }
    do {
      async let infoTask = crewLeaderUsecase.fetchMyCrewLeaderInfo()
      async let regionsTask = auctionSearchFilterUsecase.fetchAuctionSearchFilters()
      let info = try await infoTask
      regions = (try? await regionsTask)?.regions ?? []
      if let info {
        fill(with: info)
      }
      hasLoaded = true
    } catch {
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
    }
  }

  /// 칩과 서버에 보내는 지역 이름. 예) 서울 관악구, 시·도 전체는 서울
  static func regionName(_ selection: ReportCrewRegionSelection) -> String {
    [CrewFormat.shortProvinceName(selection.provinceName), selection.districtName]
      .compactMap { $0 }
      .joined(separator: " ")
  }

  func addLink() {
    guard links.count < CrewLeaderLinkListView.maxCount else { return }
    links.append(CrewLeaderLinkInput())
  }

  func removeLink(id: CrewLeaderLinkInput.ID) {
    guard links.count > 1 else { return }
    links.removeAll { $0.id == id }
  }

  func updateCareer(_ raw: String) {
    career = String(raw.filter(\.isNumber).prefix(2))
  }

  func removeRegion(_ selection: ReportCrewRegionSelection) {
    regionSelections.removeAll { $0 == selection }
  }

  /// 지역 시트를 연다. 지역 목록은 처음 열 때 받는다.
  func beginRegionEdit() async {
    regionDraft = regionSelections
    if regions.isEmpty {
      do {
        regions = try await auctionSearchFilterUsecase.fetchAuctionSearchFilters().regions
      } catch {
        self.error = error.toMercuryError() ?? MercuryError(.unknown)
        return
      }
    }
    focusedRegionID = regionSelections.first?.provinceID ?? regions.first?.id
    isRegionSheetPresented = true
  }

  func focusRegion(id: String?) {
    focusedRegionID = id
  }

  /// 시·도 전체와 그 시·도의 시·군·구는 함께 고를 수 없다 (목록 필터와 같은 규칙).
  func toggleRegion(_ selection: ReportCrewRegionSelection) {
    if let index = regionDraft.firstIndex(of: selection) {
      regionDraft.remove(at: index)
    } else {
      regionDraft.removeAll { other in
        guard other.provinceID == selection.provinceID else { return false }
        return selection.districtID == nil || other.districtID == nil
      }
      regionDraft.append(selection)
    }
  }

  func resetRegionDraft() {
    regionDraft = []
  }

  func applyRegion() {
    regionSelections = regionDraft
    isRegionSheetPresented = false
  }

  /// 신청, 저장 성공 여부. 실패하면 이유에 맞는 팝업을 띄운다.
  func submit() async -> Bool {
    guard isSubmittable, !isLoading else { return false }
    isLoading = true
    defer { isLoading = false }
    do {
      if mode == .edit {
        let request = CrewLeaderUpdateRequest(
          leaderName: leaderName.trimmingCharacters(in: .whitespacesAndNewlines),
          activityRegions: regionSelections.map(Self.regionName),
          snsLinks: filledLinks.map(snsLink),
          contact: contact.trimmingCharacters(in: .whitespacesAndNewlines),
          investmentYears: Int(career),
          certifications: certification.trimmedOrNil,
          portfolioFile: try portfolioURL.map(Self.loadPortfolio),
          profileImageFile: profileImageData.map {
            CrewAttachmentFile(fileName: "profile.jpg", mimeType: "image/jpeg", data: $0)
          }
        )
        _ = try await crewLeaderUsecase.updateCrewLeader(request)
        MercuryToast.shared.present(title: L10n.crewLeaderEditSaved, toastType: .common)
        return true
      }
      let request = CrewLeaderApplyRequest(
        leaderName: leaderName.trimmingCharacters(in: .whitespacesAndNewlines),
        activityRegions: regionSelections.map(Self.regionName),
        snsLinks: filledLinks.map(snsLink),
        contact: contact.trimmingCharacters(in: .whitespacesAndNewlines),
        introduction: introduction.trimmedOrNil,
        investmentYears: Int(career),
        certifications: certification.trimmedOrNil,
        portfolioFile: try portfolioURL.map(Self.loadPortfolio),
        profileImageFile: profileImageData.map {
          CrewAttachmentFile(fileName: "profile.jpg", mimeType: "image/jpeg", data: $0)
        }
      )
      _ = try await crewLeaderUsecase.applyCrewLeader(request)
      return true
    } catch {
      presentFailure(error)
      return false
    }
  }

  // MARK: - private method

  private func snsLink(_ input: CrewLeaderLinkInput) -> CrewSnsLink {
    CrewSnsLink(name: input.name, url: input.trimmedURL)
  }

  private func fill(with info: CrewLeaderInfo) {
    leaderName = info.name ?? ""
    contact = info.contact ?? ""
    career = info.investmentYears.map(String.init) ?? ""
    certification = info.certifications ?? ""
    existingProfileImageURL = info.profileImageURL
    existingPortfolioFileName = info.portfolioFileName
    if !info.links.isEmpty {
      links = info.links.map { CrewLeaderLinkInput(name: $0.name, url: $0.url) }
    }
    regionSelections = Self.selections(from: info.activityRegion, regions: regions)
  }

  /// 서버에는 '서울 관악구, 서울 동작구' 처럼 이어 붙여 저장된다. 지역 목록에서 같은 이름을 찾아 칩으로 되돌린다.
  /// 목록에 없는 이름은 글자 그대로 칩으로 남겨 저장할 때 잃지 않게 한다.
  static func selections(from text: String?, regions: [Region]) -> [ReportCrewRegionSelection] {
    let names = (text ?? "")
      .split(separator: ",")
      .map { $0.trimmingCharacters(in: .whitespaces) }
      .filter { !$0.isEmpty }
    return names.map { name in
      let parts = name.split(separator: " ", maxSplits: 1).map(String.init)
      let matchesProvince: (Region) -> Bool = { CrewFormat.shortProvinceName($0.displayName) == parts.first || $0.displayName == parts.first }
      if let province = regions.first(where: matchesProvince) {
        if parts.count == 1 {
          return ReportCrewRegionSelection(provinceID: province.id, provinceName: province.displayName, districtID: nil, districtName: nil)
        }
        if let district = province.districts.first(where: { $0.displayName == parts[1] }) {
          return ReportCrewRegionSelection(
            provinceID: province.id,
            provinceName: province.displayName,
            districtID: district.id,
            districtName: district.displayName
          )
        }
      }
      return ReportCrewRegionSelection(provinceID: name, provinceName: name, districtID: nil, districtName: nil)
    }
  }

  private func presentFailure(_ error: Error) {
    let message: String
    switch error {
    case let error as CrewServerError where error.statusCode == 409:
      message = L10n.crewLeaderApplyFailDuplicated
    case let error as CrewServerError:
      switch error.code {
      case .fileTooLarge: message = L10n.crewLeaderApplyFailFileSize
      case .fileNotPDF: message = L10n.crewLeaderApplyFailNotPdf
      case .fileNotImage: message = L10n.crewLeaderApplyFailNotImage
      default: message = error.statusCode == 400 ? L10n.crewLeaderApplyFailInvalid : L10n.crewLeaderApplyFailUnknown
      }
    case let error as MercuryError where error.define == .crewFileTooLarge:
      message = L10n.crewLeaderApplyFailFileSize
    case let error as MercuryError where error.define == .crewInvalidRequest:
      message = L10n.crewLeaderApplyFailInvalid
    default:
      // 네트워크 끊김 등은 앱 공통 오류 팝업으로 보여준다.
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
      return
    }
    MercuryAlert.shared.present(
      type: .confirmable(
        information: AlertConfirmInformation(
          title: L10n.crewLeaderApplyFailTitle,
          description: message,
          confirmButtonTitle: L10n.commonConfirm,
          onConfirm: { }
        )
      )
    )
  }

  /// fileImporter 가 준 URL 은 앱 밖 파일이라 접근 권한을 잠시 열고 읽는다.
  private static func loadPortfolio(from url: URL) throws -> CrewAttachmentFile {
    let isAccessing = url.startAccessingSecurityScopedResource()
    defer {
      if isAccessing { url.stopAccessingSecurityScopedResource() }
    }
    let data = try Data(contentsOf: url)
    guard data.count <= CrewAttachmentFile.maxByteCount else {
      throw CrewServerError(code: .fileTooLarge, statusCode: 413)
    }
    return CrewAttachmentFile(fileName: url.lastPathComponent, mimeType: "application/pdf", data: data)
  }
}
