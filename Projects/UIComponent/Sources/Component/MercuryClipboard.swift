//
//  MercuryClipboard.swift
//  UIComponent
//
//  Created by 최수훈 on 12/5/26.
//

import UIKit

/// 글자를 클립보드에 넣는다. Feature 모듈이 UIKit 을 직접 import 하지 않도록 여기서 감싼다.
public enum MercuryClipboard {
  public static func copy(_ text: String) {
    UIPasteboard.general.string = text
  }
}
