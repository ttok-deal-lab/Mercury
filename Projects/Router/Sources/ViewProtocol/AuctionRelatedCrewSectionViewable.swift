//
//  AuctionRelatedCrewSectionViewable.swift
//  Router
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

/// 매물 상세(A11) 아래의 '이 물건 임장크루', '이 물건 크루장 보고서' 섹션.
/// 매물 상세 모듈이 임장크루 모듈을 import 하지 않도록 앱이 구현을 주입한다 (LocationPickerMapViewable 과 같은 방식).
/// 크루도 보고서도 없으면 아무것도 그리지 않는다 (위 구분 띠 포함).
public protocol AuctionRelatedCrewSectionViewable where Self: View {
  /// salesID: 매물 상세의 매물 id (크루 대상 물건 id 와 같다)
  init(salesID: Int)
}
