//
//  ReportCrewCardFooterType.swift
//  Report
//
//  Created by 최수훈 on 11/2/26.
//

import Foundation

/// 크루 카드 아래 줄. 목록은 크루장 정보, 크루장 센터는 내 크루라 크루원 현황을 보여준다.
enum ReportCrewCardFooterType {
  case leader
  case crewMember
  /// 크루장 센터의 작성 중 크루: '이어서 작성' (오른쪽 삭제는 센터 화면이 얹는다)
  case draft
}
