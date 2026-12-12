//
//  CrewManageInfoRow.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 모집 관리 요약 상자 아래쪽 한 줄. 예) 모집 기간  2026.10.12(월)~10.22(목) 24:00
struct CrewManageInfoRow: Identifiable, Equatable {
  let label: String
  let value: String
  /// 임장일처럼 값을 진하게 보여줄 줄
  var isEmphasized: Bool = false

  var id: String { label }
}
