//
//  SampleViewerFixture.swift
//  ReportSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 샘플 로그인 사용자의 역할. 기본은 승인된 크루장이면서 참여 중인 크루가 있는 사용자다.
/// 카탈로그의 'A1 크루장도 크루원도 아님' 을 열면 켜지고, 카탈로그로 돌아오면 꺼진다.
/// 크루장 정보와 내 크루 샘플이 함께 따라야 해서 한곳에 둔다.
enum SampleViewerFixture {
  nonisolated(unsafe) static var isNeitherLeaderNorMember = false
}
