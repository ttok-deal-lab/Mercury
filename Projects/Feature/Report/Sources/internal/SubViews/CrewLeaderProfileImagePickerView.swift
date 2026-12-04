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
        } else {
          Asset.Images.camera.image
            .renderingMode(.template)
            .resizable()
            .scaledToFit()
            .frame(width: 24, height: 24)
            .foregroundStyle(Asset.Colors.neutralMuted.color)
        }
      }
      .frame(width: 72, height: 72)
      .clipShape(Circle())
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
