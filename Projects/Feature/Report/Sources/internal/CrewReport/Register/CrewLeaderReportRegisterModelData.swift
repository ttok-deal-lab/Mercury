//
//  CrewLeaderReportRegisterModelData.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain
import UIComponent

@MainActor
@Observable
final class CrewLeaderReportRegisterModelData {
  static let introLimit = 300
  /// 판매 가격은 고정이다 (기능정의서: 정가 19,900원, 크루원 할인가 9,900원, 정산 90%).
  static let listPrice = 19_900
  static let memberPrice = 9_900

  // MARK: - internal property
  private(set) var schedule: CrewSchedule?
  private(set) var targets: [CrewReportTargetOption] = []
  var selectedTargetID: Int? {
    didSet { if targetError != nil, selectedTargetID != oldValue { targetError = nil } }
  }
  private(set) var file: CrewAttachmentFile?
  var title: String = ""
  var intro: String = "" {
    didSet {
      // 300자를 넘게 붙여 넣으면 잘라 둔다.
      if intro.count > Self.introLimit { intro = String(intro.prefix(Self.introLimit)) }
    }
  }
  private(set) var fileError: CrewReportRegisterErrorType?
  private(set) var targetError: CrewReportRegisterErrorType?
  private(set) var isUploading = false
  var error: Error?

  var canSubmit: Bool {
    !isUploading
      && selectedTargetID != nil
      && file != nil
      && fileError == nil
      && !title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
  }

  // MARK: - private property
  private let scheduleID: Int
  private let crewScheduleUsecase: CrewScheduleUsecasable
  private let crewReportUsecase: CrewReportUsecasable

  // MARK: - life cycle
  init(scheduleID: Int, crewScheduleUsecase: CrewScheduleUsecasable, crewReportUsecase: CrewReportUsecasable) {
    self.scheduleID = scheduleID
    self.crewScheduleUsecase = crewScheduleUsecase
    self.crewReportUsecase = crewReportUsecase
  }

  // MARK: - internal method

  /// 대상 물건(방문 순서)과 그 밖의 임장 대상으로 고를 목록을 만든다. 처음에는 첫 대상을 고른다 (피그마).
  func load() async {
    guard schedule == nil else { return }
    do {
      let schedule = try await crewScheduleUsecase.fetchSchedule(id: scheduleID)
      self.schedule = schedule
      var targets = schedule.properties.map {
        CrewReportTargetOption(id: $0.id, propertyID: $0.id, title: CrewFormat.propertyName($0), note: nil)
      }
      if let note = schedule.targetNote, !note.isEmpty {
        targets.append(CrewReportTargetOption(id: CrewReportTargetOption.otherTargetID, propertyID: nil, title: L10n.crewDetailTargetNote, note: note))
      }
      self.targets = targets
      if selectedTargetID == nil { selectedTargetID = targets.first?.id }
    } catch {
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
    }
  }

  /// 고른 PDF 를 읽는다. 5MB 를 넘으면 파일은 두고 크기 오류를 보인다 (다른 파일을 고르면 지워진다).
  func pickFile(at url: URL) {
    let isAccessing = url.startAccessingSecurityScopedResource()
    defer { if isAccessing { url.stopAccessingSecurityScopedResource() } }
    do {
      let data = try Data(contentsOf: url)
      file = CrewAttachmentFile(fileName: url.lastPathComponent, mimeType: "application/pdf", data: data)
      fileError = data.count > CrewAttachmentFile.maxByteCount ? .fileTooLarge : nil
    } catch {
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
    }
  }

  func removeFile() {
    file = nil
    fileError = nil
  }

  /// 등록. 성공하면 true. 이미 등록한 대상이면 CrewServerError(reportAlreadyExists)를 던져 화면이 팝업을 띄운다.
  func submit() async throws -> Bool {
    guard canSubmit, let file, let selectedTargetID,
          let target = targets.first(where: { $0.id == selectedTargetID }) else { return false }
    isUploading = true
    defer { isUploading = false }
    let intro = intro.trimmingCharacters(in: .whitespacesAndNewlines)
    let request = CrewLeaderReportUploadRequest(
      scheduleId: scheduleID,
      file: file,
      title: title.trimmingCharacters(in: .whitespacesAndNewlines),
      propertyId: target.propertyID,
      previewText: intro.isEmpty ? nil : intro
    )
    do {
      _ = try await crewReportUsecase.uploadLeaderReport(request)
      return true
    } catch let error as CrewServerError {
      switch error.code {
      case .fileTooLarge:
        fileError = .fileTooLarge
        return false
      case .fileNotPDF:
        fileError = .fileNotPDF
        return false
      case .reportTargetInvalid:
        targetError = .targetInvalid
        return false
      default:
        throw error
      }
    }
  }

  #if DEBUG
  /// 샘플앱 스크린샷용: 실행 인자 `-reportRegisterPreset YES` 면 피그마 E7 처럼 파일, 제목, 소개를 채운다 (파일 고르기 창을 자동화로 열 수 없어서).
  func applyDebugPresetIfNeeded() {
    guard UserDefaults.standard.bool(forKey: "reportRegisterPreset"), file == nil else { return }
    let size = UserDefaults.standard.integer(forKey: "reportRegisterPresetSize")
    file = CrewAttachmentFile(
      fileName: "두산104동.pdf",
      mimeType: "application/pdf",
      data: Data(count: size > 0 ? size : 4_404_019)
    )
    fileError = (file?.data.count ?? 0) > CrewAttachmentFile.maxByteCount ? .fileTooLarge : nil
    title = UserDefaults.standard.string(forKey: "reportRegisterPresetTitle") ?? "실거래가 3년 비교와 적정 입찰가"
    intro = "1. 실거래가 3년 비교\n2. 상권과 학군 현장 체크\n3. 적정 입찰가 제안"
  }
  #endif
}
