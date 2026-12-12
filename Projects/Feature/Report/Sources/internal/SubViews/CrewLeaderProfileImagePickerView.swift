//
//  CrewLeaderProfileImagePickerView.swift
//  Report
//
//  Created by 최수훈 on 10/9/26.
//

import SwiftUI
import PhotosUI

import UIComponent

/// 프로필 이미지 고르기. 고른 사진은 서버가 받는 JPEG 로 바꿔 넘긴다.
struct CrewLeaderProfileImagePickerView: View {
  
  @Binding var imageData: Data?
  /// 이미 올린 프로필 이미지 (프로필 수정). 새로 고르기 전까지 보여준다.
  var existingURL: URL?
  @State private var selectedItem: PhotosPickerItem?
  @State private var previewImage: Image?
  
  var body: some View {
    PhotosPicker(selection: $selectedItem, matching: .images) {
      ZStack {
        Circle()
          .fill(Asset.Colors.neutralLight.color)
        
        if let previewImage {
          previewImage
            .resizable()
            .scaledToFill()
        } else if let existingURL {
          CachedAsyncImage(url: existingURL) { image in
            image
              .resizable()
              .scaledToFill()
          } placeholder: {
            Asset.Colors.neutralLight.color
          }
        } else {
          // 피그마: 선 카메라 아이콘 (#aeb7bc)
          Image(systemName: "camera")
            .font(.system(size: 18))
            .foregroundStyle(Asset.Colors.neutralSubtle.color)
        }
      }
      .frame(width: 72, height: 72)
      .clipShape(Circle())
      .overlay(alignment: .bottomTrailing) {
        // 사진이 있으면 오른쪽 아래 카메라 배지로 바꿀 수 있음을 알린다 (D7).
        if previewImage != nil || existingURL != nil {
          Image(systemName: "camera")
            .font(.system(size: 11))
            .foregroundStyle(Asset.Colors.neutralSubtler.color)
            .frame(width: 24, height: 24)
            .background(Circle().fill(Asset.Colors.neutralLight.color))
            .overlay(Circle().stroke(Asset.Colors.neutralWhite.color, lineWidth: 1))
            .offset(x: 2, y: 2)
        }
      }
    }
    .onChange(of: selectedItem) { _, newItem in
      guard let newItem else { return }
      Task {
        // 업로드용(JPEG Data)과 미리보기용(Image)을 따로 받아 UIKit 없이 표시한다.
        let original = try? await newItem.loadTransferable(type: Data.self)
        imageData = original.flatMap { CrewImageEncoder.jpegData(from: $0) }
        previewImage = try? await newItem.loadTransferable(type: Image.self)
      }
    }
  }
}
