//
//  CrewImageEncoder.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation
import ImageIO
import UniformTypeIdentifiers

/// 사진을 서버가 받는 JPEG 로 바꾼다. 서버는 JPEG, PNG, WEBP 만 받고 아이폰 기본 형식(HEIC)은 거절한다.
/// UIKit 없이 ImageIO 로 처리해 Feature 모듈 규칙을 지킨다.
enum CrewImageEncoder {
  /// 긴 변을 maxPixel 이하로 줄여 5MB 제한 안에 들게 한다.
  static func jpegData(from data: Data, maxPixel: Int = 1600, quality: Double = 0.85) -> Data? {
    guard let source = CGImageSourceCreateWithData(data as CFData, nil) else { return nil }
    let options: [CFString: Any] = [
      kCGImageSourceCreateThumbnailFromImageAlways: true,
      kCGImageSourceCreateThumbnailWithTransform: true,
      kCGImageSourceThumbnailMaxPixelSize: maxPixel
    ]
    guard let image = CGImageSourceCreateThumbnailAtIndex(source, 0, options as CFDictionary) else { return nil }
    let output = NSMutableData()
    guard let destination = CGImageDestinationCreateWithData(output, UTType.jpeg.identifier as CFString, 1, nil) else {
      return nil
    }
    CGImageDestinationAddImage(destination, image, [kCGImageDestinationLossyCompressionQuality: quality] as CFDictionary)
    guard CGImageDestinationFinalize(destination) else { return nil }
    return output as Data
  }
}
