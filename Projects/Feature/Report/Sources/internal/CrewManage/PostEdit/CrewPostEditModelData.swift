//
//  CrewPostEditModelData.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain
import UIComponent

/// 모집 글 수정 (E6-6). 모집예정은 모든 항목(.all), 모집 중은 임장일·시간·모임 장소·준비사항만(.meetingOnly) 고친다.
/// 이 화면에 없는 항목(모집 기간, 크루 소개, 분석할 내용, 대상 물건, 크루장 소개)은 지금 값을 그대로 보낸다.
// 비동기 메서드가 메인 스레드 밖에서 상태를 바꾸면 화면 갱신이 빠질 수 있어 메인 액터에 묶는다.
@MainActor
@Observable
final class CrewPostEditModelData {
  // MARK: - internal property
  private(set) var schedule: CrewSchedule?
  /// 모집예정에서만 고친다.
  private(set) var title = ""
  private(set) var region: CrewCreateRegion?
  private(set) var capacityText = ""
  private(set) var feeText = ""
  /// 임장일 (그날 0시)
  private(set) var scheduleDate: Date?
  /// 임장 시작·끝 (0시부터 분)
  private(set) var startMinutes = 10 * 60
  private(set) var endMinutes = 13 * 60
  var meetingPlace = ""
  /// 장소 검색으로 고른 주소와 좌표
  private(set) var meetingAddress: AddressInfo?
  private(set) var operationNotice = ""
  private(set) var regions: [Region] = []
  var isLoading = false
  var error: Error?

  var scope: CrewScheduleEditScopeType {
    schedule?.status == .upcoming ? .all : .meetingOnly
  }

  /// 제목, 지역, 정원, 참가비를 고칠 수 있는지 (모집예정)
  var isContentEditable: Bool {
    scope == .all
  }

  var timeError: String? {
    endMinutes > startMinutes ? nil : L10n.crewCreateErrorTime
  }

  /// 임장은 모집 마감 뒤여야 한다.
  var dateError: String? {
    guard let startAt, let recruitEndAt = schedule?.recruitEndAt else { return nil }
    return startAt > recruitEndAt ? nil : L10n.crewCreateErrorRecruitEnd
  }

  /// 임장일 시트에서 고를 수 있는 날: 내일(모집 마감일이 더 뒤면 그날)부터 1년
  var dateRange: ClosedRange<Date> {
    let calendar = CrewFormat.calendar
    let today = calendar.startOfDay(for: Date())
    let tomorrow = calendar.date(byAdding: .day, value: 1, to: today) ?? today
    let deadlineDay = schedule?.recruitEndAt.map { calendar.startOfDay(for: $0) } ?? tomorrow
    let lower = max(tomorrow, deadlineDay)
    let upper = calendar.date(byAdding: .day, value: 365, to: today) ?? lower
    return lower...max(lower, upper)
  }

  var meetingAddressText: String? {
    meetingAddress.map { $0.roadAddress ?? $0.jibunAddress ?? $0.displayAddress }
  }

  var canSave: Bool {
    guard let schedule, !isLoading, scheduleDate != nil, timeError == nil, dateError == nil,
          meetingPlace.trimmedOrNil != nil else { return false }
    if isContentEditable {
      guard title.trimmedOrNil != nil, region != nil, (Int(capacityText) ?? 0) >= 1, Int(feeText) != nil else { return false }
    }
    // 저장하면 크루원에게 알림이 가서 바뀐 것이 없으면 막는다.
    return makeDraft(schedule) != initialDraft
  }

  // MARK: - private property
  private let scheduleID: Int
  private let crewScheduleUsecase: CrewScheduleUsecasable
  private let operationUsecase: CrewOperationUsecasable
  private let auctionSearchFilterUsecase: AuctionSearchFilterUsecasable
  @ObservationIgnored private var initialDraft: CrewScheduleDraft?

  private var startAt: Date? {
    scheduleDate.map { Self.date($0, minutes: startMinutes) }
  }

  private var endAt: Date? {
    scheduleDate.map { Self.date($0, minutes: endMinutes) }
  }

  // MARK: - life cycle
  init(
    scheduleID: Int,
    crewScheduleUsecase: CrewScheduleUsecasable,
    operationUsecase: CrewOperationUsecasable,
    auctionSearchFilterUsecase: AuctionSearchFilterUsecasable
  ) {
    self.scheduleID = scheduleID
    self.crewScheduleUsecase = crewScheduleUsecase
    self.operationUsecase = operationUsecase
    self.auctionSearchFilterUsecase = auctionSearchFilterUsecase
  }

  // MARK: - internal method

  func onAppear() async {
    guard schedule == nil else { return }
    isLoading = true
    defer { isLoading = false }
    do {
      let loaded = try await crewScheduleUsecase.fetchSchedule(id: scheduleID)
      fill(with: loaded)
      initialDraft = makeDraft(loaded)
      schedule = loaded
    } catch {
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
      return
    }
    if isContentEditable {
      regions = (try? await auctionSearchFilterUsecase.fetchAuctionSearchFilters().regions) ?? []
    }
  }

  func editTitle(_ text: String) {
    title = text
  }

  /// 지역 시트에서 시·도와 시·군·구를 고른다 (읍·면·동은 모임 장소 주소에서 채운다).
  func selectRegion(regionID: String, districtID: String?) {
    guard let selected = regions.first(where: { $0.id == regionID }) else { return }
    let district = selected.districts.first { $0.id == districtID }
    region = CrewCreateRegion(province: selected.displayName, city: district?.displayName ?? "", district: "")
  }

  func selectScheduleDate(_ date: Date) {
    scheduleDate = CrewFormat.calendar.startOfDay(for: date)
  }

  func selectTime(start: Int, end: Int) {
    startMinutes = start
    endMinutes = end
  }

  /// 장소 검색으로 새로 고른 곳. 고친다는 뜻이라 이름도 그곳(건물 이름, 없으면 주소)으로 바꾼다.
  func selectMeetingPlace(_ place: AddressInfo) {
    meetingAddress = place
    meetingPlace = place.buildingName?.trimmedOrNil ?? place.displayAddress
  }

  func updateNotice(_ text: String) {
    operationNotice = String(text.prefix(CrewCreateModelData.noticeMaxLength))
  }

  func updateCapacity(_ text: String) {
    capacityText = String(text.filter(\.isNumber).prefix(3))
  }

  func updateFee(_ text: String) {
    feeText = String(text.filter(\.isNumber).prefix(7))
  }

  /// 임장 전날 0시부터는 보내지 않고 잠금 팝업을 띄운다. 성공하면 true
  func save() async -> Bool {
    guard let schedule, canSave, let draft = makeDraft(schedule) else { return false }
    guard !CrewEditLockPolicy.isLocked(meetingStartAt: schedule.meetingStartAt) else {
      CrewEditLockPolicy.presentAlert()
      return false
    }
    isLoading = true
    defer { isLoading = false }
    do {
      _ = try await operationUsecase.updateSchedule(scheduleId: scheduleID, draft: draft, scope: scope)
      MercuryToast.shared.present(title: L10n.crewPostEditDone, toastType: .common)
      return true
    } catch {
      handle(error, schedule: schedule)
      return false
    }
  }

  // MARK: - private method

  private func fill(with schedule: CrewSchedule) {
    title = schedule.title
    region = CrewCreateRegion(province: schedule.province, city: schedule.city, district: schedule.district)
    capacityText = String(schedule.maxParticipants)
    feeText = String(schedule.cost)
    if let start = schedule.meetingStartAt {
      scheduleDate = CrewFormat.calendar.startOfDay(for: start)
      startMinutes = Self.minutes(of: start)
    }
    if let end = schedule.meetingEndAt {
      endMinutes = Self.minutes(of: end)
    }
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
  }

  private func makeDraft(_ schedule: CrewSchedule) -> CrewScheduleDraft? {
    guard let startAt, let endAt else { return nil }
    let place = meetingAddress
    let editedRegion = isContentEditable ? region : nil
    let district: String
    if let editedRegion {
      district = editedRegion.district.isEmpty ? (place?.district ?? "") : editedRegion.district
    } else {
      district = schedule.district
    }
    return CrewScheduleDraft(
      title: isContentEditable ? (title.trimmedOrNil ?? schedule.title) : schedule.title,
      startAt: startAt,
      endAt: endAt,
      maxParticipants: isContentEditable ? (Int(capacityText) ?? schedule.maxParticipants) : schedule.maxParticipants,
      cost: isContentEditable ? (Int(feeText) ?? schedule.cost) : schedule.cost,
      description: schedule.description,
      province: editedRegion?.province ?? schedule.province,
      city: editedRegion?.city ?? schedule.city,
      district: district,
      recruitStartAt: schedule.recruitStartAt,
      recruitEndAt: schedule.recruitEndAt,
      analysisTopics: schedule.analysisTopics,
      targetNote: schedule.targetNote,
      leaderIntro: schedule.leaderIntro,
      introTemplateId: schedule.introTemplateId,
      meetingPlace: meetingPlace.trimmedOrNil,
      meetingPlaceAddress: meetingAddressText ?? schedule.meetingPlaceAddress,
      meetingPlaceLatitude: place?.latitude ?? schedule.meetingPlaceLatitude,
      meetingPlaceLongitude: place?.longitude ?? schedule.meetingPlaceLongitude,
      operationNotice: operationNotice.trimmedOrNil,
      propertyIds: schedule.propertyIds
    )
  }

  private func handle(_ error: Error, schedule: CrewSchedule) {
    if let serverError = error as? CrewServerError {
      switch serverError.statusCode {
      case 409:
        MercuryToast.shared.present(title: L10n.crewCreateErrorConflict, toastType: .urgent)
        return
      case 400 where CrewEditLockPolicy.isLocked(meetingStartAt: schedule.meetingStartAt):
        CrewEditLockPolicy.presentAlert()
        return
      default:
        break
      }
    }
    self.error = error.toMercuryError() ?? MercuryError(.unknown)
  }

  /// 그날 0시 + 분
  private static func date(_ day: Date, minutes: Int) -> Date {
    let calendar = CrewFormat.calendar
    return calendar.date(byAdding: .minute, value: minutes, to: calendar.startOfDay(for: day)) ?? day
  }

  private static func minutes(of date: Date) -> Int {
    let components = CrewFormat.calendar.dateComponents([.hour, .minute], from: date)
    return (components.hour ?? 0) * 60 + (components.minute ?? 0)
  }
}
