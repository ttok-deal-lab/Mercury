//
//  ReportCrewRangeCalendarView.swift
//  Report
//
//  Created by 최수훈 on 10/25/26.
//

import SwiftUI

import UIComponent

/// 기간 선택 달력 (v3 A6). 시작 · 끝은 primary 원 + 흰 굵은 글자, 사이는 primary.light 띠, 오늘은 테두리 원.
struct ReportCrewRangeCalendarView: View {
  let modelData: ReportCrewVisitDateModelData

  private let columns = Array(repeating: GridItem(.flexible(), spacing: 0), count: 7)
  private let cellSize: CGFloat = 36

  var body: some View {
    VStack(spacing: 16) {
      HStack(spacing: 20) {
        Button {
          modelData.moveMonth(by: -1)
        } label: {
          Asset.Images.arrowLeftNoShaft.image
            .renderingMode(.template)
            .foregroundStyle(modelData.canMoveToPreviousMonth ? Asset.Colors.neutral.color : Asset.Colors.neutralMuted.color)
        }
        .disabled(!modelData.canMoveToPreviousMonth)

        Text(modelData.monthTitle)
          .fonts(.bodyLargeBold)
          .foregroundStyle(Asset.Colors.neutral.color)

        Button {
          modelData.moveMonth(by: 1)
        } label: {
          Asset.Images.arrowRightNoShaft.image
            .renderingMode(.template)
            .foregroundStyle(Asset.Colors.neutral.color)
        }
      }

      LazyVGrid(columns: columns, spacing: 6) {
        ForEach(Array(modelData.weekdaySymbols.enumerated()), id: \.offset) { index, symbol in
          Text(symbol)
            .fonts(.bodyMiniMedium)
            .foregroundStyle(index == 0 ? Asset.Colors.critical.color : Asset.Colors.neutralSubtle.color)
            .frame(height: 24)
        }

        ForEach(Array(modelData.dayCells.enumerated()), id: \.offset) { _, day in
          if let day {
            dayCell(day)
          } else {
            Color.clear.frame(height: cellSize)
          }
        }
      }
    }
  }

  private func dayCell(_ day: Date) -> some View {
    let isEdge = modelData.isEdge(day)
    let isBetween = modelData.isBetween(day)
    let isPast = modelData.isPast(day)
    return Button {
      modelData.select(day)
    } label: {
      Text("\(modelData.calendar.component(.day, from: day))")
        .fonts(isEdge ? .bodySmallBold : .bodySmallRegular)
        .foregroundStyle(dayColor(isEdge: isEdge, isPast: isPast))
        .frame(width: cellSize, height: cellSize)
        .background {
          if isEdge {
            Circle().fill(Asset.Colors.primary.color)
          } else if modelData.isToday(day) {
            Circle().stroke(Asset.Colors.neutralSubtle.color, lineWidth: 1)
          }
        }
        .frame(maxWidth: .infinity)
        .background(band(for: day, isBetween: isBetween))
    }
    .disabled(isPast)
  }

  /// 사이 날은 칸 전체, 시작 · 끝은 안쪽 절반만 띠를 깔아 원과 이어 보이게 한다.
  private func band(for day: Date, isBetween: Bool) -> some View {
    HStack(spacing: .zero) {
      Rectangle()
        .fill(isBetween || modelData.isRangeEnd(day) ? Asset.Colors.primaryLight.color : .clear)
      Rectangle()
        .fill(isBetween || modelData.isRangeStart(day) ? Asset.Colors.primaryLight.color : .clear)
    }
    .frame(height: cellSize)
  }

  private func dayColor(isEdge: Bool, isPast: Bool) -> Color {
    if isEdge { return Asset.Colors.neutralWhite.color }
    if isPast { return Asset.Colors.neutralMuted.color }
    return Asset.Colors.neutral.color
  }
}
