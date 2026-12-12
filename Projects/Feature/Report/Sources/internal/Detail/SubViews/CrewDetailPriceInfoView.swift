//
//  CrewDetailPriceInfoView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import UIComponent

/// 가격정보: 참가비와 인원(상태에 따라 바뀌는 보조 문구), 임장일, 모집 기간, 성사 기준
struct CrewDetailPriceInfoView: View {

  let schedule: CrewSchedule
  let status: CrewMemberDisplayStatusType
  /// 취소된 크루 상세(C2-4)는 인원 줄을 숨긴다.
  var showsParticipants = true

  var body: some View {
    VStack(spacing: .zero) {
      VStack(alignment: .trailing, spacing: 4) {
        HStack(alignment: .firstTextBaseline, spacing: 16) {
          Text(L10n.reportCrewListFee)
            .fonts(.bodySmallMedium)
            .foregroundStyle(Asset.Colors.neutralSubtler.color)

          Spacer(minLength: 0)

          Text(CrewFormat.fee(schedule.cost))
            .fonts(.titleMediumBold)
            .foregroundStyle(Asset.Colors.neutral.color)
        }

        if showsParticipants {
          participantInfo()
        }
      }
      .padding(16)

      VStack(spacing: 12) {
        if let meetingStartAt = schedule.meetingStartAt {
          row(
            label: L10n.reportCrewListVisitDate,
            value: CrewFormat.meetingPeriod(start: meetingStartAt, end: schedule.meetingEndAt),
            isEmphasized: true
          )
        }

        if let recruitStartAt = schedule.recruitStartAt, let recruitEndAt = schedule.recruitEndAt {
          row(label: L10n.crewDetailRecruitPeriod, value: CrewFormat.recruitPeriod(start: recruitStartAt, end: recruitEndAt))
        } else if let recruitEndAt = schedule.recruitEndAt {
          row(label: L10n.crewDetailRecruitPeriod, value: CrewFormat.deadline(recruitEndAt))
        }

        row(label: L10n.crewDetailRequired, value: CrewFormat.people(schedule.requiredParticipants))
      }
      .padding(16)
      .background(Asset.Colors.neutralLight.color)
    }
    .clipShape(RoundedRectangle(cornerRadius: 8))
    .overlay {
      RoundedRectangle(cornerRadius: 8)
        .stroke(Asset.Colors.neutralWeak.color, lineWidth: 1)
    }
  }

  // MARK: - private method

  /// 인원 값은 primary 로 강조하고 항목 사이는 간격으로 나눈다. 예) 크루원 4/10명   성사까지 1명
  private func participantInfo() -> some View {
    HStack(spacing: 10) {
      if status == .upcoming {
        // 모집 전이라 신청 인원이 없다.
        highlighted(CrewFormat.capacity(schedule.maxParticipants), value: CrewFormat.people(schedule.maxParticipants))
      } else {
        highlighted(
          CrewFormat.crewMember(current: schedule.currentParticipants, capacity: schedule.maxParticipants),
          value: CrewFormat.seat(current: schedule.currentParticipants, capacity: schedule.maxParticipants)
        )

        if schedule.status == .closed {
          Text(L10n.reportCrewStatusSuccess)
            .foregroundStyle(Asset.Colors.primary.color)
        } else if schedule.status == .recruiting, remainingToSuccess > 0 {
          highlighted(CrewFormat.remainingToSuccess(remainingToSuccess), value: CrewFormat.people(remainingToSuccess))
        }
      }
    }
    .fonts(.bodyMicroMedium)
  }

  private var remainingToSuccess: Int {
    max(schedule.requiredParticipants - schedule.currentParticipants, 0)
  }

  /// 문장 안에서 값 부분만 primary 로 칠한다. 값을 찾지 못하면 그대로 둔다.
  private func highlighted(_ text: String, value: String) -> Text {
    guard let range = text.range(of: value) else {
      return Text(text).foregroundStyle(Asset.Colors.neutralSubtler.color)
    }
    return Text(text[..<range.lowerBound]).foregroundStyle(Asset.Colors.neutralSubtler.color)
      + Text(text[range]).foregroundStyle(Asset.Colors.primary.color)
      + Text(text[range.upperBound...]).foregroundStyle(Asset.Colors.neutralSubtler.color)
  }

  private func row(label: String, value: String, isEmphasized: Bool = false) -> some View {
    HStack(alignment: .firstTextBaseline, spacing: 16) {
      Text(label)
        .fonts(.bodySmallMedium)
        .foregroundStyle(Asset.Colors.neutralSubtler.color)

      Spacer(minLength: 0)

      Text(value)
        .fonts(isEmphasized ? .bodySmallBold : .bodySmallRegular)
        .foregroundStyle(isEmphasized ? Asset.Colors.neutral.color : Asset.Colors.neutralSubtle.color)
        .multilineTextAlignment(.trailing)
    }
  }
}
