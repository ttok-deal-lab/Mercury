//
//  CrewAlert.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import UIComponent

/// 임장크루 안내 팝업 (B6, C4-2 등). 버튼 1개는 확인, 2개는 secondary + primary 로 띄운다.
enum CrewAlert {
  static func confirm(
    title: String,
    description: String,
    confirmTitle: String = L10n.commonConfirm,
    onConfirm: @escaping () -> Void = { }
  ) {
    MercuryAlert.shared.present(
      type: .confirmable(
        information: AlertConfirmInformation(
          title: title,
          description: description,
          confirmButtonTitle: confirmTitle,
          onConfirm: onConfirm
        )
      )
    )
  }

  static func choose(
    title: String,
    description: String,
    cancelTitle: String = L10n.commonClose,
    confirmTitle: String,
    onCancel: @escaping () -> Void = { },
    onConfirm: @escaping () -> Void
  ) {
    MercuryAlert.shared.present(
      type: .cancallable(
        information: AlertCancellableInformation(
          title: title,
          description: description,
          confirmButtonTitle: confirmTitle,
          cancelButtonTitle: cancelTitle,
          onConfirm: onConfirm,
          onCancel: onCancel
        )
      )
    )
  }
}
