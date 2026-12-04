//
//  CrewDetailMeetingPlaceView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Router
import UIComponent

/// 크루 소개 아래 모임 장소 지도와 주소 복사 (C3). 참가 확정한 사람에게만 보인다.
/// 지도는 앱이 주입한 지도 뷰를 손을 대도 움직이지 않게 보여주고, 좌표가 없으면 복사 버튼만 둔다.
struct CrewDetailMeetingPlaceView<LocationPicker: LocationPickerMapViewable>: View {

  let latitude: Double?
  let longitude: Double?
  let address: String?
  let onCopyAddress: (String) -> Void

  private static var mapHeight: CGFloat { 120 }
  private static var pinSize: CGFloat { 36 }

  var body: some View {
    VStack(spacing: 12) {
      if let latitude, let longitude {
        map(latitude: latitude, longitude: longitude)
      }

      if let address, !address.isEmpty {
        copyButton(address: address)
      }
    }
    .padding(.horizontal, 20)
    .padding(.bottom, 24)
  }

  // MARK: - private method

  private func map(latitude: Double, longitude: Double) -> some View {
    LocationPicker(
      initialLatitude: latitude,
      initialLongitude: longitude,
      moveRequest: .constant(nil),
      onCenterChanged: { _, _ in },
      onMoveStarted: { }
    )
    .overlay {
      // 핀 아래 끝이 지도 중앙(모임 장소 좌표)을 가리키게 핀 높이 절반만큼 올린다.
      Asset.Images.place.image
        .resizable()
        .scaledToFit()
        .frame(width: Self.pinSize, height: Self.pinSize)
        .offset(y: -Self.pinSize / 2)
    }
    .frame(maxWidth: .infinity)
    .frame(height: Self.mapHeight)
    .clipShape(RoundedRectangle(cornerRadius: 8))
    // 스크롤 중에 지도가 움직이거나 확대되지 않게 손을 막는다.
    .allowsHitTesting(false)
  }

  private func copyButton(address: String) -> some View {
    Button {
      onCopyAddress(address)
    } label: {
      HStack(spacing: 4) {
        Asset.Images.copy.image
          .resizable()
          .frame(width: 16, height: 16)

        Text(L10n.crewDetailCopyAddress)
          .fonts(CrewButtonSizeType.regular.font)
          .foregroundStyle(Asset.Colors.neutral.color)
      }
      .frame(maxWidth: .infinity, minHeight: CrewButtonSizeType.regular.height)
      .background(CrewButtonStyleType.outline.backgroundColor)
      .clipShape(RoundedRectangle(cornerRadius: CrewButtonSizeType.regular.cornerRadius))
      .overlay {
        RoundedRectangle(cornerRadius: CrewButtonSizeType.regular.cornerRadius)
          .stroke(CrewButtonStyleType.outline.borderColor ?? .clear, lineWidth: 1)
      }
    }
    .buttonStyle(.plain)
  }
}
