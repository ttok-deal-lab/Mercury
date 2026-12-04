//
//  CrewReportRegisterErrorType.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import UIComponent

/// 보고서 등록 입력 아래에 critical 로 보여줄 오류 (크루원 보고서 제출 C6 과 같은 종류)
enum CrewReportRegisterErrorType: Equatable {
  /// 5MB 초과 (앱 검사, 서버 FILE_TOO_LARGE)
  case fileTooLarge
  /// PDF 가 아님 (서버 FILE_NOT_PDF)
  case fileNotPDF
  /// 고를 수 없는 대상 (서버 REPORT_TARGET_INVALID)
  case targetInvalid

  var message: String {
    switch self {
    case .fileTooLarge: L10n.crewLeaderApplyFailFileSize
    case .fileNotPDF: L10n.crewReportRegisterErrorPdf
    case .targetInvalid: L10n.crewReportRegisterErrorTarget
    }
  }
}
