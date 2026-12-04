//
//  CrewCreateModelData.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain
import UIComponent

/// 크루 만들기 1/3(대상 물건), 2/3(모집 정보), 3/3(소개 작성)이 함께 쓰는 입력 상태.
/// 화면을 오가도 값이 남도록 첫 화면이 만들어 다음 화면에 넘긴다.
// 비동기 메서드가 메인 스레드 밖에서 상태를 바꾸면 화면 갱신이 빠질 수 있어 메인 액터에 묶는다.
@MainActor
@Observable
final class CrewCreateModelData {
  // MARK: - 1/3 대상 물건
  private(set) var properties: [CrewCreatePropertyItem] = []
  var targetNote: String = ""

  // MARK: - 2/3 모집 정보
  private(set) var title: String = ""
  private(set) var region: CrewCreateRegion?
  /// 임장일 (그날 0시)
  private(set) var scheduleDate: Date?
  /// 임장 시작·끝 (0시부터 분)
  private(set) var startMinutes: Int = 10 * 60
  private(set) var endMinutes: Int = 13 * 60
  var recruitStartType: CrewRecruitStartType = .immediate
  /// 모집 시작 예약일 (그날 0시부터 모집)
  private(set) var recruitStartDate: Date?
  /// 모집 마감일 (그날 24:00 마감)
  private(set) var recruitEndDate: Date?
  /// 숫자만
  private(set) var capacityText: String = ""
  private(set) var feeText: String = ""
  /// 자동 입력의 '가장 빠른 매각기일'
  private(set) var earliestSalesDate: Date?
  private(set) var autoFields: Set<CrewCreateAutoFieldType> = []
  /// 자동 입력 전 값. 있으면 '자동 입력했어요. 되돌리기' 안내를 보인다.
  private(set) var prefillBackup: CrewCreatePrefillBackup?

  // MARK: - 3/3 소개 작성
  var leaderIntro: CrewCreateLeaderIntro?
  private(set) var description: String = ""
  private(set) var analysisTopics: Set<CrewAnalysisTopicType> = []
  var meetingPlace: String = ""
  /// 장소 검색으로 고른 주소와 좌표
  private(set) var meetingAddress: AddressInfo?
  var operationNotice: String = ""

  // MARK: - 상태
  /// 임시저장했거나 이어서 작성하는 크루
  private(set) var scheduleID: Int?
  private(set) var regions: [Region] = []
  var isLoading: Bool = false
  var error: Error?

  static let maxPropertyCount = CrewPropertySelection.maxCount
  static let targetNoteMaxLength = 300
  static let descriptionMaxLength = 2_000
  static let noticeMaxLength = 500
  /// 모집 기간 3~30일
  static let recruitDayRange = 3...30

  /// 1/3 다음: 경매 물건이 있거나 그 밖의 임장 대상을 적었을 때
  var canProceedFromTarget: Bool {
    !properties.isEmpty || targetNote.trimmedOrNil != nil
  }

  /// 2/3 다음, 임시저장에 필요한 값이 모두 맞을 때
  var isRecruitInfoValid: Bool {
    title.trimmedOrNil != nil
      && region != nil
      && scheduleDate != nil
      && timeError == nil
      && recruitEndDate != nil
      && recruitError == nil
      && reserveError == nil
      && capacity.map { $0 >= 1 } == true
      && Int(feeText) != nil
  }

  /// 모집 시작하기: 모집 정보와 대상, 모임 장소가 있어야 한다.
  var canPublish: Bool {
    canProceedFromTarget && isRecruitInfoValid && meetingPlace.trimmedOrNil != nil
  }

  var hasInput: Bool {
    !properties.isEmpty || targetNote.trimmedOrNil != nil || title.trimmedOrNil != nil || scheduleID != nil
  }

  var capacity: Int? {
    Int(capacityText)
  }

  /// 성사 기준 ⌈정원 × 0.5⌉
  var requiredParticipants: Int? {
    guard let capacity, capacity > 0 else { return nil }
    return (capacity + 1) / 2
  }

  var timeError: String? {
    endMinutes > startMinutes ? nil : L10n.crewCreateErrorTime
  }

  /// 모집 기간 3~30일, 임장 시작 전 마감
  var recruitError: String? {
    guard let deadline = recruitDeadline else { return nil }
    let start = recruitStartAt ?? Date()
    let days = deadline.timeIntervalSince(start) / 86_400
    if days < Double(Self.recruitDayRange.lowerBound) || days > Double(Self.recruitDayRange.upperBound) {
      return L10n.crewCreateErrorRecruitPeriod
    }
    if let meetingStartAt, deadline > meetingStartAt {
      return L10n.crewCreateErrorRecruitEnd
    }
    return nil
  }

  /// 예약은 내일부터 30일 안
  var reserveError: String? {
    guard recruitStartType == .reserved else { return nil }
    guard let recruitStartAt else { return L10n.crewCreateRecruitStartPlaceholder }
    let now = Date()
    let limit = now.addingTimeInterval(Double(Self.recruitDayRange.upperBound) * 86_400)
    return recruitStartAt > now && recruitStartAt <= limit ? nil : L10n.crewCreateErrorReserve
  }

  var meetingStartAt: Date? {
    scheduleDate.map { Self.date($0, minutes: startMinutes) }
  }

  /// 모집 시작 예약 일시 (바로 시작이면 nil)
  var recruitStartAt: Date? {
    guard recruitStartType == .reserved, let recruitStartDate else { return nil }
    return CrewFormat.calendar.startOfDay(for: recruitStartDate)
  }

  /// 마감일 24:00 = 다음 날 0시
  var recruitDeadline: Date? {
    guard let recruitEndDate else { return nil }
    let calendar = CrewFormat.calendar
    return calendar.date(byAdding: .day, value: 1, to: calendar.startOfDay(for: recruitEndDate))
  }

  /// 크루 소개에 물건 요약을 다시 넣을 수 있는지 (경매 물건이 있을 때만)
  var canReinsertSummary: Bool {
    !properties.isEmpty
  }

  // MARK: - private property
  private let operationUsecase: CrewOperationUsecasable
  private let introTemplateUsecase: CrewIntroTemplateUsecasable
  private let crewScheduleUsecase: CrewScheduleUsecasable
  private let auctionSearchFilterUsecase: AuctionSearchFilterUsecasable
  /// 이어서 작성할 크루. 처음 화면에 들어올 때 한 번 불러온다.
  private let resumeScheduleID: Int?
  private var hasLoaded = false
  /// 마지막으로 자동 입력에 쓴 물건 (같은 물건이면 다시 채우지 않는다)
  private var prefilledPropertyIDs: [Int] = []
  /// 크루 소개에 넣은 마지막 물건 요약 (다시 넣기에서 이 부분만 바꾼다)
  private var lastSummary: String?

  // MARK: - life cycle
  init(
    scheduleID: Int?,
    operationUsecase: CrewOperationUsecasable,
    introTemplateUsecase: CrewIntroTemplateUsecasable,
    crewScheduleUsecase: CrewScheduleUsecasable,
    auctionSearchFilterUsecase: AuctionSearchFilterUsecasable
  ) {
    self.resumeScheduleID = scheduleID
    self.scheduleID = scheduleID
    self.operationUsecase = operationUsecase
    self.introTemplateUsecase = introTemplateUsecase
    self.crewScheduleUsecase = crewScheduleUsecase
    self.auctionSearchFilterUsecase = auctionSearchFilterUsecase
  }

  // MARK: - internal method

  /// 이어서 작성이면 크루를 불러와 채우고, 새 크루면 대표 템플릿을 크루장 소개로 둔다.
  func onAppear() async {
    guard !hasLoaded else { return }
    hasLoaded = true
    isLoading = true
    defer { isLoading = false }
    do {
      let templates = (try? await introTemplateUsecase.fetchTemplates().templates) ?? []
      if let resumeScheduleID {
        let schedule = try await crewScheduleUsecase.fetchSchedule(id: resumeScheduleID)
        fill(with: schedule, templates: templates)
      } else if let representative = templates.first(where: \.isRepresentative) {
        leaderIntro = .template(representative)
      }
    } catch {
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
    }
  }

  // MARK: 1/3

  func removeProperty(_ id: Int) {
    properties.removeAll { $0.id == id }
  }

  func moveProperties(from source: IndexSet, to destination: Int) {
    properties.move(fromOffsets: source, toOffset: destination)
  }

  /// 찜한 물건, 물건 검색에서 고른 물건을 끝에 붙인다 (10개까지).
  func addProperties(_ items: [CrewCreatePropertyItem]) {
    let existingIDs = Set(properties.map(\.id))
    let newItems = items.filter { !existingIDs.contains($0.id) }
    let room = max(0, Self.maxPropertyCount - properties.count)
    properties.append(contentsOf: newItems.prefix(room))
  }

  func updateTargetNote(_ text: String) {
    targetNote = String(text.prefix(Self.targetNoteMaxLength))
  }

  /// 1/3 다음: 물건이 바뀌었으면 찜한 물건으로 모집 글을 채운다. 자동 입력이 안 돼도 직접 쓰면 되니 다음으로 간다.
  func prepareRecruitInfo() async {
    let ids = properties.map(\.id)
    guard !ids.isEmpty, ids != prefilledPropertyIDs else { return }
    isLoading = true
    defer { isLoading = false }
    guard let prefill = try? await operationUsecase.prefill(propertyIds: ids) else { return }
    prefilledPropertyIDs = ids
    apply(prefill)
  }

  // MARK: 2/3

  func editTitle(_ text: String) {
    guard text != title else { return }
    title = text
    autoFields.remove(.title)
  }

  func loadRegions() async {
    guard regions.isEmpty else { return }
    do {
      regions = try await auctionSearchFilterUsecase.fetchAuctionSearchFilters().regions
    } catch {
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
    }
  }

  /// 지역 시트에서 시·도와 시·군·구를 고른다 (읍·면·동은 모임 장소 주소에서 채운다).
  func selectRegion(regionID: String, districtID: String?) {
    guard let selected = regions.first(where: { $0.id == regionID }) else { return }
    let district = selected.districts.first { $0.id == districtID }
    region = CrewCreateRegion(province: selected.displayName, city: district?.displayName ?? "", district: "")
    autoFields.remove(.region)
  }

  func selectScheduleDate(_ date: Date) {
    scheduleDate = CrewFormat.calendar.startOfDay(for: date)
    autoFields.remove(.scheduleDate)
  }

  func selectTime(start: Int, end: Int) {
    startMinutes = start
    endMinutes = end
  }

  func selectRecruitStartDate(_ date: Date) {
    recruitStartDate = CrewFormat.calendar.startOfDay(for: date)
  }

  func selectRecruitEndDate(_ date: Date) {
    recruitEndDate = CrewFormat.calendar.startOfDay(for: date)
    autoFields.remove(.recruitEnd)
  }

  func updateCapacity(_ text: String) {
    capacityText = String(text.filter(\.isNumber).prefix(3))
  }

  func updateFee(_ text: String) {
    feeText = String(text.filter(\.isNumber).prefix(7))
  }

  /// 자동 입력 전 값으로 돌린다.
  func revertPrefill() {
    guard let backup = prefillBackup else { return }
    title = backup.title
    region = backup.region
    scheduleDate = backup.scheduleDate
    recruitEndDate = backup.recruitEndDate
    description = backup.description
    autoFields = backup.autoFields
    prefillBackup = nil
    lastSummary = nil
  }

  // MARK: 3/3

  func editDescription(_ text: String) {
    let limited = String(text.prefix(Self.descriptionMaxLength))
    guard limited != description else { return }
    description = limited
    autoFields.remove(.description)
  }

  func updateNotice(_ text: String) {
    operationNotice = String(text.prefix(Self.noticeMaxLength))
  }

  func toggleAnalysisTopic(_ topic: CrewAnalysisTopicType) {
    if analysisTopics.contains(topic) {
      analysisTopics.remove(topic)
    } else {
      analysisTopics.insert(topic)
    }
  }

  /// 장소 검색으로 고른 곳. 이름 칸이 비어 있으면 건물 이름이나 주소로 채운다.
  func selectMeetingPlace(_ place: AddressInfo) {
    meetingAddress = place
    if meetingPlace.trimmedOrNil == nil {
      meetingPlace = place.buildingName?.trimmedOrNil ?? place.displayAddress
    }
  }

  /// 같은 규칙으로 물건 요약을 다시 받아 크루 소개의 요약 부분만 바꾼다.
  func reinsertSummary() async {
    let ids = properties.map(\.id)
    guard !ids.isEmpty else { return }
    isLoading = true
    defer { isLoading = false }
    do {
      let prefill = try await operationUsecase.prefill(propertyIds: ids)
      guard let summary = prefill.description?.trimmedOrNil else { return }
      var text = description
      if let lastSummary, let range = text.range(of: lastSummary) {
        text.replaceSubrange(range, with: summary)
      } else if text.trimmedOrNil == nil {
        text = summary
      } else {
        text = summary + "\n\n" + text
      }
      description = String(text.prefix(Self.descriptionMaxLength))
      lastSummary = summary
      if description == summary {
        autoFields.insert(.description)
      }
    } catch {
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
    }
  }

  /// 임시저장 (작성 중으로 저장). 성공하면 true
  func saveDraft() async -> Bool {
    isLoading = true
    defer { isLoading = false }
    do {
      _ = try await save()
      MercuryToast.shared.present(title: L10n.crewCreateDraftSaved, toastType: .common)
      return true
    } catch {
      handle(error)
      return false
    }
  }

  /// 저장 뒤 모집 시작(게시). 성공하면 크루 id
  func publish() async -> Int? {
    isLoading = true
    defer { isLoading = false }
    do {
      let id = try await save()
      _ = try await operationUsecase.publish(scheduleId: id)
      MercuryToast.shared.present(title: L10n.crewCreatePublished, toastType: .common)
      return id
    } catch {
      handle(error)
      return nil
    }
  }

  // MARK: - private method

  /// 처음이면 만들고, 이미 있으면 내용과 대상 물건을 바꾼다.
  private func save() async throws -> Int {
    guard let draft = makeDraft() else { throw MercuryError(.crewInvalidRequest) }
    if let scheduleID {
      _ = try await operationUsecase.updateSchedule(scheduleId: scheduleID, draft: draft, scope: .all)
      _ = try await operationUsecase.setProperties(scheduleId: scheduleID, propertyIds: draft.propertyIds)
      return scheduleID
    }
    let schedule = try await operationUsecase.createSchedule(draft)
    scheduleID = schedule.id
    return schedule.id
  }

  private func makeDraft() -> CrewScheduleDraft? {
    guard let title = title.trimmedOrNil, let region, let scheduleDate,
          let capacity, let cost = Int(feeText) else { return nil }
    let place = meetingAddress
    return CrewScheduleDraft(
      title: title,
      startAt: Self.date(scheduleDate, minutes: startMinutes),
      endAt: Self.date(scheduleDate, minutes: endMinutes),
      maxParticipants: capacity,
      cost: cost,
      description: description.trimmedOrNil,
      province: region.province,
      city: region.city,
      district: region.district.isEmpty ? (place?.district ?? "") : region.district,
      recruitStartAt: recruitStartAt,
      recruitEndAt: recruitDeadline,
      analysisTopics: CrewAnalysisTopicType.allCases.filter { analysisTopics.contains($0) },
      targetNote: targetNote.trimmedOrNil,
      leaderIntro: leaderIntro?.templateId == nil ? leaderIntro?.content.trimmedOrNil : nil,
      introTemplateId: leaderIntro?.templateId,
      meetingPlace: meetingPlace.trimmedOrNil,
      meetingPlaceAddress: place.map { $0.roadAddress ?? $0.jibunAddress ?? $0.displayAddress },
      meetingPlaceLatitude: place?.latitude,
      meetingPlaceLongitude: place?.longitude,
      operationNotice: operationNotice.trimmedOrNil,
      propertyIds: properties.map(\.id)
    )
  }

  /// 비어 있거나 아직 자동인 항목만 채운다. 크루장이 고친 값은 그대로 둔다.
  private func apply(_ prefill: CrewSchedulePrefill) {
    let backup = CrewCreatePrefillBackup(
      title: title,
      region: region,
      scheduleDate: scheduleDate,
      recruitEndDate: recruitEndDate,
      description: description,
      autoFields: autoFields
    )
    var isApplied = false
    if let value = prefill.title?.trimmedOrNil, title.trimmedOrNil == nil || autoFields.contains(.title) {
      title = value
      autoFields.insert(.title)
      isApplied = true
    }
    if let province = prefill.province, let city = prefill.city, region == nil || autoFields.contains(.region) {
      region = CrewCreateRegion(province: province, city: city, district: prefill.district ?? "")
      autoFields.insert(.region)
      isApplied = true
    }
    if let date = prefill.scheduleDate, scheduleDate == nil || autoFields.contains(.scheduleDate) {
      scheduleDate = CrewFormat.calendar.startOfDay(for: date)
      autoFields.insert(.scheduleDate)
      isApplied = true
    }
    if let deadline = prefill.recruitEndAt, recruitEndDate == nil || autoFields.contains(.recruitEnd) {
      recruitEndDate = Self.endDay(ofDeadline: deadline)
      autoFields.insert(.recruitEnd)
      isApplied = true
    }
    if let summary = prefill.description?.trimmedOrNil, description.trimmedOrNil == nil || autoFields.contains(.description) {
      description = String(summary.prefix(Self.descriptionMaxLength))
      lastSummary = summary
      autoFields.insert(.description)
      isApplied = true
    }
    earliestSalesDate = prefill.earliestSalesDate
    if isApplied {
      prefillBackup = backup
    }
  }

  /// 이어서 작성: 저장된 크루로 모든 칸을 채운다.
  private func fill(with schedule: CrewSchedule, templates: [CrewIntroTemplate]) {
    let calendar = CrewFormat.calendar
    properties = schedule.properties.sorted { $0.visitOrder < $1.visitOrder }.map(CrewCreatePropertyItem.init)
    prefilledPropertyIDs = properties.map(\.id)
    targetNote = schedule.targetNote ?? ""
    title = schedule.title
    region = CrewCreateRegion(province: schedule.province, city: schedule.city, district: schedule.district)
    if let start = schedule.meetingStartAt {
      scheduleDate = calendar.startOfDay(for: start)
      startMinutes = Self.minutes(of: start)
    }
    if let end = schedule.meetingEndAt {
      endMinutes = Self.minutes(of: end)
    }
    if let recruitStartAt = schedule.recruitStartAt, recruitStartAt > Date() {
      recruitStartType = .reserved
      recruitStartDate = calendar.startOfDay(for: recruitStartAt)
    }
    recruitEndDate = schedule.recruitEndAt.map(Self.endDay(ofDeadline:))
    capacityText = schedule.maxParticipants > 0 ? String(schedule.maxParticipants) : ""
    feeText = String(schedule.cost)
    description = schedule.description ?? ""
    analysisTopics = Set(schedule.analysisTopics)
    meetingPlace = schedule.meetingPlace ?? ""
    if let latitude = schedule.meetingPlaceLatitude, let longitude = schedule.meetingPlaceLongitude {
      meetingAddress = AddressInfo(
        zipCode: nil,
        roadAddress: schedule.meetingPlaceAddress,
        jibunAddress: nil,
        buildingName: nil,
        province: nil,
        city: nil,
        district: nil,
        latitude: latitude,
        longitude: longitude
      )
    }
    operationNotice = schedule.operationNotice ?? ""
    if let templateID = schedule.introTemplateId, let template = templates.first(where: { $0.id == templateID }) {
      leaderIntro = .template(template)
    } else if let intro = schedule.leaderIntro?.trimmedOrNil {
      leaderIntro = CrewCreateLeaderIntro(title: L10n.crewCreateFieldLeaderIntro, content: intro, templateId: nil, isRepresentative: false)
    }
  }

  private func handle(_ error: Error) {
    if let serverError = error as? CrewServerError {
      switch serverError.statusCode {
      case 409:
        MercuryToast.shared.present(title: L10n.crewCreateErrorConflict, toastType: .urgent)
        return
      case 400:
        MercuryAlert.shared.present(
          type: .confirmable(
            information: AlertConfirmInformation(
              title: L10n.crewCreateErrorPublishTitle,
              description: serverError.message?.trimmedOrNil ?? L10n.crewCreateErrorPublishDesc,
              confirmButtonTitle: L10n.commonConfirm,
              onConfirm: { }
            )
          )
        )
        return
      default:
        break
      }
    }
    self.error = error.toMercuryError() ?? MercuryError(.unknown)
  }

  /// 그날 0시 + 분
  private static func date(_ day: Date, minutes: Int) -> Date {
    CrewFormat.calendar.date(byAdding: .minute, value: minutes, to: CrewFormat.calendar.startOfDay(for: day)) ?? day
  }

  private static func minutes(of date: Date) -> Int {
    let components = CrewFormat.calendar.dateComponents([.hour, .minute], from: date)
    return (components.hour ?? 0) * 60 + (components.minute ?? 0)
  }

  /// 마감 일시에서 마감일을 구한다. 0시는 전날 24:00 마감이다.
  private static func endDay(ofDeadline deadline: Date) -> Date {
    let calendar = CrewFormat.calendar
    let start = calendar.startOfDay(for: deadline)
    guard deadline == start else { return start }
    return calendar.date(byAdding: .day, value: -1, to: start) ?? start
  }
}
