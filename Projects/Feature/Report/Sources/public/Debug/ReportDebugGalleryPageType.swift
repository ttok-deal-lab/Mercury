//
//  ReportDebugGalleryPageType.swift
//  Report
//
//  Created by 최수훈 on 12/4/26.
//

#if DEBUG
import Foundation

/// 샘플 앱에서 공통 표기, 상태 표, 공통 뷰를 한눈에 확인하는 견본 화면 종류
public enum ReportDebugGalleryPageType: String, CaseIterable, Identifiable {
  case format
  case memberStates
  case leaderStates
  case components

  public var id: String { rawValue }

  public var title: String {
    switch self {
    case .format: "견본: 표기"
    case .memberStates: "견본: 상태 표 (크루원, 일반 사용자)"
    case .leaderStates: "견본: 상태 표 (크루장)"
    case .components: "견본: 공통 뷰"
    }
  }
}
#endif
