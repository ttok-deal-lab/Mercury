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

@Observable
final class CrewLeaderApplyDetailModelData {
  // MARK: - internal property
  var profileImageData: Data?
  var reportFileURL: URL?
  var introduction: String = ""
  var links: [CrewLeaderLinkInput] = [CrewLeaderLinkInput()]
  var contact: String = ""
  /// 투자 경력(년). 숫자만 보관한다.
  var career: String = ""
  var isLoading: Bool = false
  var error: Error?
  
  /// 디자인상 필수(*) 항목: 프로필 이미지 · 링크 1개 이상 · 연락처
  var isSubmittable: Bool {
    profileImageData != nil
      && !snsLinks.isEmpty
      && !contact.trimmingCharacters(in: .whitespaces).isEmpty
  }
  
  // MARK: - private property
  private let crewLeaderUsecase: CrewLeaderUsecasable
  
  private var snsLinks: [String] {
    links
      .map { $0.url.trimmingCharacters(in: .whitespacesAndNewlines) }
      .filter { !$0.isEmpty }
  }
  
  // MARK: - life cycle
  init(crewLeaderUsecase: CrewLeaderUsecasable) {
    self.crewLeaderUsecase = crewLeaderUsecase
  }
  
  // MARK: - internal method
  func addLink() {
    links.append(CrewLeaderLinkInput())
  }
  
  func removeLink(id: CrewLeaderLinkInput.ID) {
    guard links.count > 1 else { return }
    links.removeAll { $0.id == id }
  }
  
  func updateCareer(_ raw: String) {
    career = raw.filter(\.isNumber)
  }
  
  /// 신청 성공 여부. 실패하면 error 를 채워 alert 로 보여준다.
  /// 프로필 이미지는 서버 스펙에 필드가 없어 보내지 않는다.
  func submit() async -> Bool {
    isLoading = true
    defer { isLoading = false }
    do {
      let request = CrewLeaderApplyRequest(
        introduction: introduction.trimmedOrNil,
        snsLinks: snsLinks,
        contact: contact.trimmedOrNil,
        investmentYears: Int(career),
        portfolioFile: try reportFileURL.map(Self.loadAttachment)
      )
      _ = try await crewLeaderUsecase.applyCrewLeader(request)
      return true
    } catch {
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
      return false
    }
  }
  
  // MARK: - private method
  
  /// fileImporter 가 준 URL 은 앱 밖 파일이라 접근 권한을 잠시 열고 읽는다.
  private static func loadAttachment(from url: URL) throws -> CrewAttachmentFile {
    let isAccessing = url.startAccessingSecurityScopedResource()
    defer {
      if isAccessing { url.stopAccessingSecurityScopedResource() }
    }
    let data = try Data(contentsOf: url)
    guard data.count <= CrewAttachmentFile.maxByteCount else {
      throw MercuryError(.crewFileTooLarge)
    }
    let mimeType = UTType(filenameExtension: url.pathExtension)?.preferredMIMEType ?? "application/octet-stream"
    return CrewAttachmentFile(fileName: url.lastPathComponent, mimeType: mimeType, data: data)
  }
}
