//
//  CrewMemberReportSubmitModelData.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain
import UIComponent

// 비동기 응답이 화면 상태를 메인 밖에서 동시에 바꾸지 않게 메인 액터에서 갱신한다.
@Observable
@MainActor
final class CrewMemberReportSubmitModelData {
  // MARK: - internal property
  private(set) var targets: [CrewReportTargetOption] = []
  private(set) var selectedTargetID: Int?
  private(set) var file: CrewAttachmentFile?
  var title = ""
  /// 기본은 크루원만 (#373)
  var visibility: CrewReportVisibilityType = .crewOnly
  private(set) var fileError: CrewReportRegisterErrorType?
  private(set) var targetError: CrewReportRegisterErrorType?
  private(set) var isLoading = false
  private(set) var isUploading = false
  var error: Error?

  var canSubmit: Bool {
    selectedTargetID != nil && file != nil && fileError == nil && !trimmedTitle.isEmpty && !isUploading
  }

  // MARK: - private property
  private let scheduleID: Int
  private let crewScheduleUsecase: CrewScheduleUsecasable
  private let crewReportUsecase: CrewReportUsecasable

  private var trimmedTitle: String {
    title.trimmingCharacters(in: .whitespacesAndNewlines)
  }

  // MARK: - life cycle
  init(scheduleID: Int, crewScheduleUsecase: CrewScheduleUsecasable, crewReportUsecase: CrewReportUsecasable) {
    self.scheduleID = scheduleID
    self.crewScheduleUsecase = crewScheduleUsecase
    self.crewReportUsecase = crewReportUsecase
  }

  // MARK: - internal method

  /// 대상은 크루의 물건(방문 순서)과, 있으면 그 밖의 임장 대상. 첫 대상을 골라 둔다.
  func load() async {
    guard targets.isEmpty else { return }
    isLoading = true
    defer { isLoading = false }
    do {
      let schedule = try await crewScheduleUsecase.fetchSchedule(id: scheduleID)
      var targets = schedule.properties.map {
        CrewReportTargetOption(id: $0.id, propertyID: $0.id, title: CrewFormat.propertyName($0), note: nil)
      }
      if let note = schedule.targetNote, !note.isEmpty {
        targets.append(CrewReportTargetOption(id: CrewReportTargetOption.otherTargetID, propertyID: nil, title: L10n.crewDetailTargetNote, note: note))
      }
      self.targets = targets
      selectedTargetID = targets.first?.id
    } catch {
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
    }
  }

  func select(_ target: CrewReportTargetOption) {
    selectedTargetID = target.id
    targetError = nil
  }

  /// 5MB 를 넘으면 고른 파일은 두고 안내만 바꿔 다시 고르게 한다.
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

  /// 제출. 성공하면 true. 용량, PDF 아님, 대상 오류는 그 자리 안내로 바꾸고 false.
  /// 이미 낸 대상이면 CrewServerError(reportAlreadyExists)를 던져 화면이 팝업을 띄운다.
  func submit() async throws -> Bool {
    guard canSubmit, let file, let selectedTargetID,
          let target = targets.first(where: { $0.id == selectedTargetID }) else { return false }
    isUploading = true
    defer { isUploading = false }
    let request = CrewMemberReportUploadRequest(
      scheduleId: scheduleID,
      file: file,
      title: trimmedTitle,
      propertyId: target.propertyID,
      visibility: visibility
    )
    do {
      _ = try await crewReportUsecase.uploadMemberReport(request)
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
  /// 샘플앱 스크린샷용: 실행 인자 `-reportSubmitPreset YES` 면 피그마 C6 처럼 파일과 제목을 채운다 (파일 고르기 창을 자동화로 열 수 없어서).
  /// `-reportSubmitPresetSize <바이트>` 로 5MB 를 넘기면 용량 안내를 볼 수 있다.
  func applyDebugPresetIfNeeded() {
    guard UserDefaults.standard.bool(forKey: "reportSubmitPreset"), file == nil else { return }
    let size = UserDefaults.standard.integer(forKey: "reportSubmitPresetSize")
    file = CrewAttachmentFile(fileName: "두산104동_임장정리.pdf", mimeType: "application/pdf", data: Data(count: size > 0 ? size : 2_202_009))
    fileError = (file?.data.count ?? 0) > CrewAttachmentFile.maxByteCount ? .fileTooLarge : nil
    title = "봉천 두산아파트 104동 임장 정리"
  }
  #endif
}
