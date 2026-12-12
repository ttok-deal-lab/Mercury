//
//  ReportDebugComponentGalleryView.swift
//  Report
//
//  Created by 최수훈 on 12/4/26.
//

#if DEBUG
import SwiftUI

import Domain
import UIComponent

/// 크루 카드, 라벨, 모집 막대, 정보 행, 버튼, 하단 버튼 영역, 팝업, 입력을 한 화면에 모은다.
struct ReportDebugComponentGalleryView: View {

  private typealias Fixture = ReportDebugGalleryFixture

  @State private var text = "봉천임장왕"

  private var leader: CrewLeaderSummary {
    CrewLeaderSummary(crewLeaderUserId: 9, leaderName: "봉천임장왕", profileImageURL: nil, averageRating: 4.8, reviewCount: 12, crewCount: 8)
  }

  private func item(_ status: CrewScheduleStatusType, remainingSeats: Int = 6, isDirectInput: Bool = false, isNewLeader: Bool = false) -> ReportCrewItem {
    let base = Fixture.schedule(status: status, remainingSeats: remainingSeats)
    let schedule = CrewSchedule(
      id: base.id,
      crewLeaderUserId: base.crewLeaderUserId,
      title: base.title,
      description: nil,
      status: status,
      province: base.province,
      city: base.city,
      district: base.district,
      meetingStartAt: base.meetingStartAt,
      meetingEndAt: base.meetingEndAt,
      maxParticipants: base.maxParticipants,
      currentParticipants: base.currentParticipants,
      requiredParticipants: base.requiredParticipants,
      remainingSeats: base.remainingSeats,
      cost: base.cost,
      recruitStartAt: base.recruitStartAt,
      recruitEndAt: base.recruitEndAt,
      targetNote: isDirectInput ? "신림동 재개발 구역 일대 골목 상권" : nil,
      propertyIds: isDirectInput ? [] : base.propertyIds,
      leader: isNewLeader
        ? CrewLeaderSummary(crewLeaderUserId: 8, leaderName: "노량진새내기", profileImageURL: nil, averageRating: 0, reviewCount: 0, crewCount: 1)
        : leader,
      meetingPlace: nil,
      operationNotice: nil
    )
    return ReportCrewItem(schedule: schedule, now: Fixture.now)
  }

  var body: some View {
    VStack(alignment: .leading, spacing: 24) {
      ReportDebugGalleryRowView(caption: "크루 카드: 모집중") {
        ReportCrewItemView(item: item(.recruiting))
      }
      ReportDebugGalleryRowView(caption: "크루 카드: 모집예정 (정원만)") {
        ReportCrewItemView(item: item(.upcoming))
      }
      ReportDebugGalleryRowView(caption: "크루 카드: 남은 자리 20% 이하, 직접 입력, 신규 크루장") {
        ReportCrewItemView(item: item(.recruiting, remainingSeats: 2, isDirectInput: true, isNewLeader: true))
      }
      ReportDebugGalleryRowView(caption: "크루 카드: 크루장 센터 (크루원 현황)") {
        ReportCrewItemView(item: item(.recruiting, remainingSeats: 6), footer: .crewMember)
      }

      ReportDebugGalleryRowView(caption: "라벨 20 / 24") {
        HStack(spacing: 4) {
          CrewStatusLabelView(title: "모집중", tone: .primary)
          CrewStatusLabelView(title: "모집예정", tone: .neutral)
          CrewStatusLabelView(title: "결제 대기", tone: .critical)
          CrewStatusLabelView(title: "모집중", tone: .primary, size: .large)
          CrewStatusLabelView(title: "임장 D-2", tone: .neutral, size: .large)
          CrewStatusLabelView(title: "마감 D-3", tone: .critical, size: .large)
        }
      }

      ReportDebugGalleryRowView(caption: "모집 막대") {
        HStack(spacing: 12) {
          CrewSeatBarView(filledRatio: 0.4)
          CrewSeatBarView(filledRatio: 0.8, isCritical: true)
          CrewSeatBarView(filledRatio: nil)
        }
      }

      ReportDebugGalleryRowView(caption: "정보 행") {
        VStack(spacing: 20) {
          CrewInfoRowView(label: "임장일", value: CrewFormat.meetingPeriod(start: Fixture.date(2026, 10, 25, 10), end: Fixture.date(2026, 10, 25, 13)))
          CrewInfoRowView(label: "성사 기준", value: "5명")
        }
      }

      ReportDebugGalleryRowView(caption: "버튼 56 / 48 / 44 / 36 / 32") {
        VStack(spacing: 8) {
          CrewButtonView(title: "참가 신청하기", action: { })
          CrewButtonView(title: "공유하기", style: .secondary, size: .medium, action: { })
          CrewButtonView(title: "주소 복사", style: .outline, size: .regular, action: { })
          HStack(spacing: 8) {
            CrewButtonView(title: "신청 취소", style: .secondary, size: .small, action: { })
            CrewButtonView(title: "결제하기", size: .small, action: { })
          }
          HStack(spacing: 8) {
            CrewButtonView(title: "신청하기", size: .mini, isFullWidth: false, action: { })
            CrewButtonView(title: "참가 취소", style: .secondary, size: .mini, isFullWidth: false, action: { })
            Spacer()
          }
        }
      }

      ReportDebugGalleryRowView(caption: "하단 버튼 영역: 1개 / 2개 / 비활성") {
        VStack(spacing: 0) {
          CrewDetailBottomBarView(action: .apply, onPrimary: { })
          CrewDetailBottomBarView(action: .payOrCancelApply, onPrimary: { })
          CrewDetailBottomBarView(action: .seatFull, onPrimary: { })
        }
        .padding(.horizontal, -20)
      }

      ReportDebugGalleryRowView(caption: "팝업 (기존 MercuryAlert)") {
        HStack(spacing: 8) {
          CrewButtonView(title: "확인 1개", style: .secondary, size: .small) {
            MercuryAlert.shared.present(type: .confirmable(information: AlertConfirmInformation(
              title: "남은 자리가 없어요",
              description: "다른 분이 먼저 신청해서\n자리가 다 찼어요.",
              confirmButtonTitle: L10n.commonConfirm,
              onConfirm: { }
            )))
          }
          CrewButtonView(title: "닫기 + 주 버튼", style: .secondary, size: .small) {
            MercuryAlert.shared.present(type: .cancallable(information: AlertCancellableInformation(
              title: "참가를 취소할까요?",
              description: "15,000원(50%)을\n결제수단으로 돌려드려요.",
              confirmButtonTitle: L10n.crewActionCancelJoin,
              cancelButtonTitle: L10n.commonClose,
              onConfirm: { },
              onCancel: { }
            )))
          }
        }
      }

      ReportDebugGalleryRowView(caption: "입력 (기존 CrewLeaderTextFieldView)") {
        CrewLeaderTextFieldView(text: $text, placeholder: "예) 공인중개사", showsClearButton: true)
      }
    }
  }
}
#endif
