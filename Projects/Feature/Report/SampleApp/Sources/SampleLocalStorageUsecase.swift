//
//  SampleLocalStorageUsecase.swift
//  ReportSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 기기 저장소 대신 메모리에 담는다. 최근 검색어 화면(A7)을 바로 볼 수 있게 와이어프레임의 검색어를 넣어 둔다.
final class SampleLocalStorageUsecase: LocalStorageUsecasable, @unchecked Sendable {
  static let shared = SampleLocalStorageUsecase()
  
  private var storage: [String: Any] = [
    "crewLatestSearchText": ["봉천동", "신림 재개발", "봉천임장왕", "흑석"]
  ]
  
  func isKeyExist(forKey key: String) async -> Bool {
    storage[key] != nil
  }
  
  func setModel<T: Codable>(_ value: T, forKey key: String) async {
    storage[key] = value
  }
  
  func getModel<T: Codable>(forKey key: String, as type: T.Type) async -> T? {
    storage[key] as? T
  }
  
  func set<T>(_ value: T, forKey key: String) async {
    storage[key] = value
  }
  
  func get<T>(forKey key: String) async -> T? {
    storage[key] as? T
  }
  
  func remove(forKey key: String) async {
    storage[key] = nil
  }
}
