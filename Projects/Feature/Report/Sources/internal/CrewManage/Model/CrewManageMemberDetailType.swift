//
//  CrewManageMemberDetailType.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 크루원 줄 둘째 줄의 인원 뒤 문구
enum CrewManageMemberDetailType: Equatable {
  /// 인원만 (성사, 임장 완료 크루의 미리보기)
  case none
  /// 예) 10.14(수) 결제, 10.16(금) 취소, 15,000원 환불
  case text(String)
  /// 결제 마감 시각. 남은 시간은 매초 바뀐다 (예: 12:03 남음).
  case paymentDue(Date)
}
