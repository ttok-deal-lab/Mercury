//
//  CrewRoomCreateModelData.swift
//  Report
//
//  Created by 최수훈 on 10/9/26.
//

import Foundation

import AppFoundation
import Domain

@Observable
final class CrewRoomCreateModelData {
  // MARK: - internal property
  var title: String = ""
  var introduction: String = ""
  /// 지역 선택 시트에 쓰는 시/도·구/군 목록 (홈 지역 필터와 같은 서버 데이터)
  var regions: [Region] = []
  var selectedRegion: Region?
  var selectedDistrict: District?
  /// 모임장소 (주소 검색/지도에서 고른 주소)
  var place: AddressInfo?
  /// 세부 주소 (동·호수 등 직접 입력)
  var address: String = ""
  /// 임장 날짜 + 시작 시간
  var visitDate: Date?
  /// 같은 날 종료 시간
  var visitEndDate: Date?
  var recruitStartDate: Date?
  var recruitEndDate: Date?
  /// 숫자만 보관한다.
  var maxMembers: String = ""
  var fee: String = ""
  var selectedAnalysisTypes: [CrewAnalysisType] = []
  /// 선택한 분석 항목 전체에 대한 내용 (항목별이 아니라 하나의 에디터)
  var analysisContent: String = ""
  var isLoading: Bool = false
  var error: Error?
  
  /// 예) 2026.10.20 10:00~13:00
  var visitDateText: String? {
    guard let visitDate, let visitEndDate else { return nil }
    return "\(Self.dateTimeFormatter.string(from: visitDate))~\(Self.timeFormatter.string(from: visitEndDate))"
  }
  
  /// 지역 칩 표시. 예) 서울특별시 종로구
  var regionText: String? {
    guard let selectedRegion else { return nil }
    return [selectedRegion.displayName, selectedDistrict?.displayName].compactMap { $0 }.joined(separator: " ")
  }
  
  /// 주소 검색 결과의 "서비스 가능 지역" 판정 기준. 서버 기준이 없어 고른 지역(시/도) 과 같은 시/도면 가능으로 본다.
  var serviceRegionName: String? {
    selectedRegion?.displayName
  }
  
  var recruitPeriodText: String? {
    guard let start = recruitStartDate, let end = recruitEndDate else { return nil }
    return "\(Self.dateFormatter.string(from: start))-\(Self.dateFormatter.string(from: end))"
  }
  
  /// 분석 섹션 제목: 선택한 항목을 칩 순서대로 " / " 로 이어 붙인다. 예) 상권분석 / 주변인프라 / 시세
  var analysisSectionTitle: String {
    CrewAnalysisType.allCases
      .filter { selectedAnalysisTypes.contains($0) }
      .map(\.title)
      .joined(separator: " / ")
  }
  
  /// 참가비 표시용 (천 단위 구분)
  var feeText: String {
    guard let value = Int(fee) else { return "" }
    return Self.feeFormatter.string(from: NSNumber(value: value)) ?? fee
  }
  
  /// 디자인상 필수(*) 항목이 모두 채워졌는지
  var isSubmittable: Bool {
    !title.trimmingCharacters(in: .whitespaces).isEmpty
      && selectedRegion != nil
      && place != nil
      && visitDate != nil
      && visitEndDate != nil
      && recruitStartDate != nil
      && recruitEndDate != nil
      && !maxMembers.isEmpty
      && !fee.isEmpty
  }
  
  // MARK: - private property
  private static let dateFormatter: DateFormatter = {
    let formatter = DateFormatter()
    formatter.dateFormat = "yyyy.MM.dd"
    return formatter
  }()
  
  private static let dateTimeFormatter: DateFormatter = {
    let formatter = DateFormatter()
    formatter.dateFormat = "yyyy.MM.dd HH:mm"
    return formatter
  }()
  
  private static let timeFormatter: DateFormatter = {
    let formatter = DateFormatter()
    formatter.dateFormat = "HH:mm"
    return formatter
  }()
  
  private static let feeFormatter: NumberFormatter = {
    let formatter = NumberFormatter()
    formatter.numberStyle = .decimal
    return formatter
  }()
  
  private let auctionSearchFilterUsecase: AuctionSearchFilterUsecasable
  private let crewScheduleUsecase: CrewScheduleUsecasable
  
  // MARK: - life cycle
  init(auctionSearchFilterUsecase: AuctionSearchFilterUsecasable, crewScheduleUsecase: CrewScheduleUsecasable) {
    self.auctionSearchFilterUsecase = auctionSearchFilterUsecase
    self.crewScheduleUsecase = crewScheduleUsecase
  }
  
  // MARK: - internal method
  func loadRegions() async {
    guard regions.isEmpty else { return }
    do {
      regions = try await auctionSearchFilterUsecase.fetchAuctionSearchFilters().regions
    } catch {
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
    }
  }
  
  func selectRegion(id: String) {
    guard selectedRegion?.id != id else { return }
    selectedRegion = regions.first { $0.id == id }
    selectedDistrict = nil
  }
  
  func selectDistrict(id: String) {
    selectedDistrict = selectedRegion?.districts.first { $0.id == id }
  }
  
  func updateMaxMembers(_ raw: String) {
    maxMembers = raw.filter(\.isNumber)
  }
  
  func updateFee(_ raw: String) {
    fee = raw.filter(\.isNumber)
  }
  
  func toggleAnalysisType(_ type: CrewAnalysisType) {
    if let index = selectedAnalysisTypes.firstIndex(of: type) {
      selectedAnalysisTypes.remove(at: index)
    } else {
      selectedAnalysisTypes.append(type)
    }
  }
  
  func updateRecruitPeriod(start: Date, end: Date) {
    recruitStartDate = start
    recruitEndDate = max(start, end)
  }
  
  func updateVisitDate(start: Date, end: Date) {
    visitDate = start
    visitEndDate = end
  }
  
  /// 크루 만들기 (DRAFT 생성). 물건 지정 · 모집 시작은 물건 선택 UI 가 생기면 이어 붙인다.
  func submit() async -> Bool {
    guard let request = makeCreateRequest() else { return false }
    isLoading = true
    defer { isLoading = false }
    do {
      _ = try await crewScheduleUsecase.createSchedule(request)
      return true
    } catch {
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
      return false
    }
  }
  
  // MARK: - private method
  
  private func makeCreateRequest() -> CrewScheduleCreateRequest? {
    guard let visitDate, let visitEndDate, let place,
          let maxParticipants = Int(maxMembers), let cost = Int(fee),
          let title = title.trimmedOrNil else { return nil }
    let meetingPlace = [place.displayAddress, address.trimmedOrNil]
      .compactMap { $0 }
      .joined(separator: " ")
    return CrewScheduleCreateRequest(
      title: title,
      startAt: visitDate,
      endAt: visitEndDate,
      maxParticipants: maxParticipants,
      cost: cost,
      description: introduction.trimmedOrNil,
      // 시·도는 카카오 주소가 "서울" 처럼 줄여 주므로 지역 시트의 정식 명칭(서울특별시) 을 우선한다.
      // 동·읍·면은 지역 시트에 없어 모임장소 주소의 행정구역을 쓴다.
      province: selectedRegion?.displayName ?? place.province ?? "",
      city: place.city ?? selectedDistrict?.displayName ?? "",
      district: place.district ?? "",
      recruitEndAt: recruitEndAt(before: visitDate),
      meetingPlace: meetingPlace.trimmedOrNil,
      operationNotice: operationNotice
    )
  }
  
  /// 모집 종료일 23:59 에 마감. 서버 정책상 임장 시작 전이어야 해서 넘으면 시작 1분 전으로 당긴다.
  private func recruitEndAt(before visitStart: Date) -> Date? {
    guard let recruitEndDate else { return nil }
    let calendar = Calendar.current
    let endOfDay = calendar.date(bySettingHour: 23, minute: 59, second: 0, of: recruitEndDate) ?? recruitEndDate
    return min(endOfDay, visitStart.addingTimeInterval(-60))
  }
  
  /// 분석 항목은 서버 필드가 없어 운영 안내에 "항목 제목 + 내용" 으로 담는다.
  private var operationNotice: String? {
    guard !selectedAnalysisTypes.isEmpty else { return nil }
    return [analysisSectionTitle, analysisContent.trimmedOrNil]
      .compactMap { $0 }
      .joined(separator: "\n")
  }
}
