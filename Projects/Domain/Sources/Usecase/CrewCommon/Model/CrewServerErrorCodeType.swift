//
//  CrewServerErrorCodeType.swift
//  Domain
//
//  Created by 최수훈 on 12/4/26.
//

import Foundation

/// 임장크루 API 오류 응답의 errorCode. 화면이 팝업 문구와 다음 동작을 나누는 기준이다.
public enum CrewServerErrorCodeType: String, Sendable, CaseIterable {
  /// 모집 중이 아닌 크루에 신청 (모집예정, 마감)
  case crewNotRecruiting = "CREW_NOT_RECRUITING"
  /// 남은 자리 없음
  case crewSeatFull = "CREW_SEAT_FULL"
  /// 결제 시간 지남
  case crewPaymentExpired = "CREW_PAYMENT_EXPIRED"
  /// 결제 실패, 승인 금액 다름, 다시 쓸 수 없는 결제 번호 (결제 준비부터 다시)
  case crewPaymentFailed = "CREW_PAYMENT_FAILED"
  /// 결제하려는 크루가 취소됨
  case crewScheduleCancelled = "CREW_SCHEDULE_CANCELLED"
  /// 취소할 수 없는 참가 (모집 마감 뒤 참가 확정 등)
  case crewMatchNotCancellable = "CREW_MATCH_NOT_CANCELLABLE"
  /// 진행 중 크루가 있어 탈퇴, 크루장 등록 취소 불가. 역할과 건수가 함께 온다.
  case crewInProgress = "CREW_IN_PROGRESS"
  /// 크루장이 차단한 회원의 참가 신청, 댓글 작성
  case crewBlocked = "CREW_BLOCKED"
  /// 100P 단위 아님, 보유보다 많음, 결제 금액보다 많음
  case pointInvalidAmount = "POINT_INVALID_AMOUNT"
  case fileNotPDF = "FILE_NOT_PDF"
  /// 파일 하나 5MB 초과, 요청 전체 11MB 초과
  case fileTooLarge = "FILE_TOO_LARGE"
  case fileNotImage = "FILE_NOT_IMAGE"
  /// 소개 템플릿 5개 초과 (만들기, 복제)
  case introTemplateLimitExceeded = "INTRO_TEMPLATE_LIMIT_EXCEEDED"
  /// 대표 템플릿 삭제, 대표에서 뺌
  case introTemplateRepresentativeRequired = "INTRO_TEMPLATE_REPRESENTATIVE_REQUIRED"
  case reportVisibilityInvalid = "REPORT_VISIBILITY_INVALID"
  /// 크루원만 공개 보고서인데 내 보고서를 내지 않음
  case reportLocked = "REPORT_LOCKED"
  /// 같은 크루, 같은 대상, 같은 작성자 보고서가 이미 있음
  case reportAlreadyExists = "REPORT_ALREADY_EXISTS"
  /// 그 크루의 물건이 아님, 그 밖의 임장 대상이 없는 크루
  case reportTargetInvalid = "REPORT_TARGET_INVALID"
  /// 닉네임 형식, 금칙어
  case nicknameInvalid = "NICKNAME_INVALID"
  case nicknameDuplicated = "NICKNAME_DUPLICATED"
  /// 같은 대상 중복 신고
  case contentReportDuplicated = "CONTENT_REPORT_DUPLICATED"
  /// 휴면 계정 로그인
  case userDormant = "USER_DORMANT"
  /// 정지 계정의 회원 조회, 로그아웃 말고 다른 API
  case userSuspended = "USER_SUSPENDED"
  /// errorCode 가 없거나 앱이 모르는 값. statusCode 로 구분한다.
  case unknown = "UNKNOWN"
}
