// swiftlint:disable all
// Generated using SwiftGen — https://github.com/SwiftGen/SwiftGen

import Foundation

// swiftlint:disable superfluous_disable_command file_length implicit_return prefer_self_in_static_references

// MARK: - Strings

// swiftlint:disable explicit_type_interface function_parameter_count identifier_name line_length
// swiftlint:disable nesting type_body_length type_name vertical_whitespace_opening_braces
public enum L10n {
  /// 감정가
  public static let auctionDetailAppraisalPrice = L10n.tr("Localizable", "auction_detail_appraisal_price", fallback: "감정가")
  /// 감정가대비
  public static let auctionDetailAppraisalRatio = L10n.tr("Localizable", "auction_detail_appraisal_ratio", fallback: "감정가대비")
  /// 감정가와 동일
  public static let auctionDetailAppraisalSame = L10n.tr("Localizable", "auction_detail_appraisal_same", fallback: "감정가와 동일")
  /// 경매 정보
  public static let auctionDetailAuctionInfoTitle = L10n.tr("Localizable", "auction_detail_auction_info_title", fallback: "경매 정보")
  /// 일반입찰
  public static let auctionDetailBidGeneral = L10n.tr("Localizable", "auction_detail_bid_general", fallback: "일반입찰")
  /// 제한입찰
  public static let auctionDetailBidLimited = L10n.tr("Localizable", "auction_detail_bid_limited", fallback: "제한입찰")
  /// 입찰방식
  public static let auctionDetailBidType = L10n.tr("Localizable", "auction_detail_bid_type", fallback: "입찰방식")
  /// 사건번호: %@
  public static func auctionDetailCaseNumber(_ p1: Any) -> String {
    return L10n.tr("Localizable", "auction_detail_case_number", String(describing: p1), fallback: "사건번호: %@")
  }
  /// 매각 D-%@
  public static func auctionDetailChipSaleDday(_ p1: Any) -> String {
    return L10n.tr("Localizable", "auction_detail_chip_sale_dday", String(describing: p1), fallback: "매각 D-%@")
  }
  /// 매각 종료
  public static let auctionDetailChipSaleEnded = L10n.tr("Localizable", "auction_detail_chip_sale_ended", fallback: "매각 종료")
  /// 오늘 매각
  public static let auctionDetailChipSaleToday = L10n.tr("Localizable", "auction_detail_chip_sale_today", fallback: "오늘 매각")
  /// 낙찰 완료
  public static let auctionDetailChipSold = L10n.tr("Localizable", "auction_detail_chip_sold", fallback: "낙찰 완료")
  /// 담당
  public static let auctionDetailCourtCharge = L10n.tr("Localizable", "auction_detail_court_charge", fallback: "담당")
  /// 관할법원
  public static let auctionDetailCourtJurisdiction = L10n.tr("Localizable", "auction_detail_court_jurisdiction", fallback: "관할법원")
  /// 법원정보
  public static let auctionDetailCourtTitle = L10n.tr("Localizable", "auction_detail_court_title", fallback: "법원정보")
  /// 공급 %@㎡
  public static func auctionDetailExclusiveArea(_ p1: Any) -> String {
    return L10n.tr("Localizable", "auction_detail_exclusive_area", String(describing: p1), fallback: "공급 %@㎡")
  }
  /// 배당종기일
  public static let auctionDetailHistoryDistributionDeadline = L10n.tr("Localizable", "auction_detail_history_distribution_deadline", fallback: "배당종기일")
  /// 현황조사일
  public static let auctionDetailHistoryInvestigationDate = L10n.tr("Localizable", "auction_detail_history_investigation_date", fallback: "현황조사일")
  /// 최신
  public static let auctionDetailHistoryLatest = L10n.tr("Localizable", "auction_detail_history_latest", fallback: "최신")
  /// 최저매각
  public static let auctionDetailHistoryMinPrice = L10n.tr("Localizable", "auction_detail_history_min_price", fallback: "최저매각")
  /// 결과
  public static let auctionDetailHistoryResult = L10n.tr("Localizable", "auction_detail_history_result", fallback: "결과")
  /// 경매개시일
  public static let auctionDetailHistoryStartDate = L10n.tr("Localizable", "auction_detail_history_start_date", fallback: "경매개시일")
  /// 경매 히스토리
  public static let auctionDetailHistoryTitle = L10n.tr("Localizable", "auction_detail_history_title", fallback: "경매 히스토리")
  /// 목록 상세내역
  public static let auctionDetailListDetail = L10n.tr("Localizable", "auction_detail_list_detail", fallback: "목록 상세내역")
  /// 위치 정보를 불러오는 중이에요
  public static let auctionDetailLoadingLocation = L10n.tr("Localizable", "auction_detail_loading_location", fallback: "위치 정보를 불러오는 중이에요")
  /// 최저매각가격
  public static let auctionDetailMinSalePrice = L10n.tr("Localizable", "auction_detail_min_sale_price", fallback: "최저매각가격")
  /// 표시할 위치 정보를 찾지 못했어요
  public static let auctionDetailNoLocation = L10n.tr("Localizable", "auction_detail_no_location", fallback: "표시할 위치 정보를 찾지 못했어요")
  /// 물건 위치
  public static let auctionDetailPropertyLocation = L10n.tr("Localizable", "auction_detail_property_location", fallback: "물건 위치")
  /// 접수마감
  public static let auctionDetailReceptionDeadline = L10n.tr("Localizable", "auction_detail_reception_deadline", fallback: "접수마감")
  /// 취소
  public static let auctionDetailResultCanceled = L10n.tr("Localizable", "auction_detail_result_canceled", fallback: "취소")
  /// 유찰
  public static let auctionDetailResultFailed = L10n.tr("Localizable", "auction_detail_result_failed", fallback: "유찰")
  /// 연기
  public static let auctionDetailResultPostponed = L10n.tr("Localizable", "auction_detail_result_postponed", fallback: "연기")
  /// 낙찰
  public static let auctionDetailResultSold = L10n.tr("Localizable", "auction_detail_result_sold", fallback: "낙찰")
  /// 매각기일
  public static let auctionDetailSaleDate = L10n.tr("Localizable", "auction_detail_sale_date", fallback: "매각기일")
  /// 매각장소
  public static let auctionDetailSaleLocation = L10n.tr("Localizable", "auction_detail_sale_location", fallback: "매각장소")
  /// 매각비고
  public static let auctionDetailSaleNote = L10n.tr("Localizable", "auction_detail_sale_note", fallback: "매각비고")
  /// 매각
  public static let auctionDetailSaleStatus = L10n.tr("Localizable", "auction_detail_sale_status", fallback: "매각")
  /// 매물번호 %@
  public static func auctionDetailSalesNumber(_ p1: Any) -> String {
    return L10n.tr("Localizable", "auction_detail_sales_number", String(describing: p1), fallback: "매물번호 %@")
  }
  /// 경매정보
  public static let auctionDetailTabAuctionInfo = L10n.tr("Localizable", "auction_detail_tab_auction_info", fallback: "경매정보")
  /// 권리분석
  public static let auctionDetailTabRightsAnalysis = L10n.tr("Localizable", "auction_detail_tab_rights_analysis", fallback: "권리분석")
  /// 경매상태
  public static let auctionFilterAuctionStatus = L10n.tr("Localizable", "auction_filter_auction_status", fallback: "경매상태")
  /// 낙찰
  public static let auctionFilterBidWon = L10n.tr("Localizable", "auction_filter_bidWon", fallback: "낙찰")
  /// 건물용도
  public static let auctionFilterBuildingUsage = L10n.tr("Localizable", "auction_filter_building_usage", fallback: "건물용도")
  /// %1$@ 외 %2$@
  public static func auctionFilterMultiSelect(_ p1: Any, _ p2: Any) -> String {
    return L10n.tr("Localizable", "auction_filter_multi_select", String(describing: p1), String(describing: p2), fallback: "%1$@ 외 %2$@")
  }
  /// 가격
  public static let auctionFilterPrice = L10n.tr("Localizable", "auction_filter_price", fallback: "가격")
  /// 임장보고서가 존재해 정확한 정보를 확인할 수 있어요.
  public static let auctionIntroduceCertifiedListingDescription = L10n.tr("Localizable", "auction_introduce_certified_listing_description", fallback: "임장보고서가 존재해 정확한 정보를 확인할 수 있어요.")
  /// 인증매물
  public static let auctionIntroduceCertifiedListingTitleA = L10n.tr("Localizable", "auction_introduce_certified_listing_title_A", fallback: "인증매물")
  /// 이란
  public static let auctionIntroduceCertifiedListingTitleB = L10n.tr("Localizable", "auction_introduce_certified_listing_title_B", fallback: "이란")
  /// 상품
  public static let auctionItem = L10n.tr("Localizable", "auction_item", fallback: "상품")
  /// 기일 임박 순
  public static let auctionSortByImpendingDueDate = L10n.tr("Localizable", "auction_sort_by_impending_due_date", fallback: "기일 임박 순")
  /// 최신 등록순
  public static let auctionSortByLatestRegistration = L10n.tr("Localizable", "auction_sort_by_latest_registration", fallback: "최신 등록순")
  /// 유찰 적은 순
  public static let auctionSortByLessBidding = L10n.tr("Localizable", "auction_sort_by_less_bidding", fallback: "유찰 적은 순")
  /// 관심 많은 순
  public static let auctionSortByMostInterested = L10n.tr("Localizable", "auction_sort_by_most_interested", fallback: "관심 많은 순")
  /// 가격 높은 순
  public static let auctionSortByPriceHigher = L10n.tr("Localizable", "auction_sort_by_price_higher", fallback: "가격 높은 순")
  /// 가격 낮은 순
  public static let auctionSortByPriceLower = L10n.tr("Localizable", "auction_sort_by_price_lower", fallback: "가격 낮은 순")
  /// 앱 버전
  public static let commonAppVersion = L10n.tr("Localizable", "common_app_version", fallback: "앱 버전")
  /// 취소
  public static let commonCancel = L10n.tr("Localizable", "common_cancel", fallback: "취소")
  /// 인증매물
  public static let commonCertifiedAuction = L10n.tr("Localizable", "common_certified_auction", fallback: "인증매물")
  /// 닫기
  public static let commonClose = L10n.tr("Localizable", "common_close", fallback: "닫기")
  /// 확인
  public static let commonConfirm = L10n.tr("Localizable", "common_confirm", fallback: "확인")
  /// 유찰 %@회
  public static func commonFailedBidCount(_ p1: Any) -> String {
    return L10n.tr("Localizable", "common_failed_bid_count", String(describing: p1), fallback: "유찰 %@회")
  }
  /// 아니오
  public static let commonNo = L10n.tr("Localizable", "common_no", fallback: "아니오")
  /// %@원
  public static func commonWon(_ p1: Any) -> String {
    return L10n.tr("Localizable", "common_won", String(describing: p1), fallback: "%@원")
  }
  /// 네
  public static let commonYes = L10n.tr("Localizable", "common_yes", fallback: "네")
  /// 서울중앙지방법원
  public static let courtSeoulCentral = L10n.tr("Localizable", "court_seoul_central", fallback: "서울중앙지방법원")
  /// 서울동부지방법원
  public static let courtSeoulEastern = L10n.tr("Localizable", "court_seoul_eastern", fallback: "서울동부지방법원")
  /// 서울북부지방법원
  public static let courtSeoulNorthern = L10n.tr("Localizable", "court_seoul_northern", fallback: "서울북부지방법원")
  /// 서울남부지방법원
  public static let courtSeoulSouthern = L10n.tr("Localizable", "court_seoul_southern", fallback: "서울남부지방법원")
  /// 서울서부지방법원
  public static let courtSeoulWestern = L10n.tr("Localizable", "court_seoul_western", fallback: "서울서부지방법원")
  /// 1년 동안 접속하지 않아
  /// 휴면 상태가 됐어요. 해제하면
  /// 바로 다시 이용할 수 있어요.
  public static let crewAccountDormantMessage = L10n.tr("Localizable", "crew_account_dormant_message", fallback: "1년 동안 접속하지 않아\n휴면 상태가 됐어요. 해제하면\n바로 다시 이용할 수 있어요.")
  /// 휴면 해제
  public static let crewAccountDormantRelease = L10n.tr("Localizable", "crew_account_dormant_release", fallback: "휴면 해제")
  /// 휴면 상태인 계정이에요
  public static let crewAccountDormantTitle = L10n.tr("Localizable", "crew_account_dormant_title", fallback: "휴면 상태인 계정이에요")
  /// 운영 중이던 크루 %@건이 취소됐어요.
  public static func crewAccountSuspendedLeader(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_account_suspended_leader", String(describing: p1), fallback: "운영 중이던 크루 %@건이 취소됐어요.")
  }
  /// 크루원에게는 전액 환불됐어요.
  public static let crewAccountSuspendedLeaderRefund = L10n.tr("Localizable", "crew_account_suspended_leader_refund", fallback: "크루원에게는 전액 환불됐어요.")
  /// 참가 중이던 크루 %@건이 취소됐어요.
  public static func crewAccountSuspendedMember(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_account_suspended_member", String(describing: p1), fallback: "참가 중이던 크루 %@건이 취소됐어요.")
  }
  /// 환불은 1:1 문의로 신청해주세요.
  public static let crewAccountSuspendedMemberRefund = L10n.tr("Localizable", "crew_account_suspended_member_refund", fallback: "환불은 1:1 문의로 신청해주세요.")
  /// %@ 이용이 정지됐어요.
  public static func crewAccountSuspendedReason(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_account_suspended_reason", String(describing: p1), fallback: "%@ 이용이 정지됐어요.")
  }
  /// 운영정책 위반으로 이용이 정지됐어요.
  public static let crewAccountSuspendedReasonDefault = L10n.tr("Localizable", "crew_account_suspended_reason_default", fallback: "운영정책 위반으로 이용이 정지됐어요.")
  /// 이용이 정지된 계정이에요
  public static let crewAccountSuspendedTitle = L10n.tr("Localizable", "crew_account_suspended_title", fallback: "이용이 정지된 계정이에요")
  /// 참가 신청하기
  public static let crewActionApply = L10n.tr("Localizable", "crew_action_apply", fallback: "참가 신청하기")
  /// 참가 신청할 수 없는 크루예요
  public static let crewActionBlocked = L10n.tr("Localizable", "crew_action_blocked", fallback: "참가 신청할 수 없는 크루예요")
  /// 신청 취소
  public static let crewActionCancelApply = L10n.tr("Localizable", "crew_action_cancel_apply", fallback: "신청 취소")
  /// 참가 취소
  public static let crewActionCancelJoin = L10n.tr("Localizable", "crew_action_cancel_join", fallback: "참가 취소")
  /// 임장 완료 처리
  public static let crewActionComplete = L10n.tr("Localizable", "crew_action_complete", fallback: "임장 완료 처리")
  /// 이어서 작성
  public static let crewActionContinueDraft = L10n.tr("Localizable", "crew_action_continue_draft", fallback: "이어서 작성")
  /// 모집 글 수정
  public static let crewActionEditPost = L10n.tr("Localizable", "crew_action_edit_post", fallback: "모집 글 수정")
  /// 리뷰 수정
  public static let crewActionEditReview = L10n.tr("Localizable", "crew_action_edit_review", fallback: "리뷰 수정")
  /// 크루장 보고서
  public static let crewActionLeaderReport = L10n.tr("Localizable", "crew_action_leader_report", fallback: "크루장 보고서")
  /// 오픈 알림 받기
  public static let crewActionOpenAlarm = L10n.tr("Localizable", "crew_action_open_alarm", fallback: "오픈 알림 받기")
  /// 오픈 알림 취소
  public static let crewActionOpenAlarmCancel = L10n.tr("Localizable", "crew_action_open_alarm_cancel", fallback: "오픈 알림 취소")
  /// 결제하기
  public static let crewActionPay = L10n.tr("Localizable", "crew_action_pay", fallback: "결제하기")
  /// 모집이 마감됐어요
  public static let crewActionRecruitClosed = L10n.tr("Localizable", "crew_action_recruit_closed", fallback: "모집이 마감됐어요")
  /// 크루장 보고서 등록
  public static let crewActionRegisterReport = L10n.tr("Localizable", "crew_action_register_report", fallback: "크루장 보고서 등록")
  /// 정원이 다 찼어요
  public static let crewActionSeatFull = L10n.tr("Localizable", "crew_action_seat_full", fallback: "정원이 다 찼어요")
  /// 보고서 제출
  public static let crewActionSubmitReport = L10n.tr("Localizable", "crew_action_submit_report", fallback: "보고서 제출")
  /// 모임 장소 보기
  public static let crewActionViewPlace = L10n.tr("Localizable", "crew_action_view_place", fallback: "모임 장소 보기")
  /// 보고서 보기
  public static let crewActionViewReport = L10n.tr("Localizable", "crew_action_view_report", fallback: "보고서 보기")
  /// 리뷰 작성
  public static let crewActionWriteReview = L10n.tr("Localizable", "crew_action_write_review", fallback: "리뷰 작성")
  /// 참가 인원
  public static let crewApplyCount = L10n.tr("Localizable", "crew_apply_count", fallback: "참가 인원")
  /// 다른 크루를 둘러봐 주세요.
  public static let crewApplyFailBlockedDesc = L10n.tr("Localizable", "crew_apply_fail_blocked_desc", fallback: "다른 크루를 둘러봐 주세요.")
  /// 내 크루에서 신청 상태를 확인해주세요.
  public static let crewApplyFailDuplicatedDesc = L10n.tr("Localizable", "crew_apply_fail_duplicated_desc", fallback: "내 크루에서 신청 상태를 확인해주세요.")
  /// 이미 신청한 크루예요
  public static let crewApplyFailDuplicatedTitle = L10n.tr("Localizable", "crew_apply_fail_duplicated_title", fallback: "이미 신청한 크루예요")
  /// 모집이 끝났거나 아직 시작하지 않았어요.
  public static let crewApplyFailNotRecruitingDesc = L10n.tr("Localizable", "crew_apply_fail_not_recruiting_desc", fallback: "모집이 끝났거나 아직 시작하지 않았어요.")
  /// 모집 중인 크루가 아니에요
  public static let crewApplyFailNotRecruitingTitle = L10n.tr("Localizable", "crew_apply_fail_not_recruiting_title", fallback: "모집 중인 크루가 아니에요")
  /// 다른 분이 먼저 신청해서
  /// 자리가 다 찼어요.
  public static let crewApplyFailSeatFullDesc = L10n.tr("Localizable", "crew_apply_fail_seat_full_desc", fallback: "다른 분이 먼저 신청해서\n자리가 다 찼어요.")
  /// 남은 자리가 없어요
  public static let crewApplyFailSeatFullTitle = L10n.tr("Localizable", "crew_apply_fail_seat_full_title", fallback: "남은 자리가 없어요")
  /// 신청하면 바로 참가가 확정돼요.
  public static let crewApplyFreeGuide = L10n.tr("Localizable", "crew_apply_free_guide", fallback: "신청하면 바로 참가가 확정돼요.")
  /// 30분 안에 결제하면 참가가 확정돼요.
  public static let crewApplyPayGuide = L10n.tr("Localizable", "crew_apply_pay_guide", fallback: "30분 안에 결제하면 참가가 확정돼요.")
  /// 참가 신청
  public static let crewApplyTitle = L10n.tr("Localizable", "crew_apply_title", fallback: "참가 신청")
  /// 차단하면 이 사용자는 내 크루에
  /// 참가 신청하거나 댓글을 쓸 수 없어요.
  /// 이미 참가한 크루는 그대로예요.
  public static let crewBlockConfirmByLeader = L10n.tr("Localizable", "crew_block_confirm_by_leader", fallback: "차단하면 이 사용자는 내 크루에\n참가 신청하거나 댓글을 쓸 수 없어요.\n이미 참가한 크루는 그대로예요.")
  /// %@ 님을 차단했어요.
  public static func crewBlockConfirmDone(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_block_confirm_done", String(describing: p1), fallback: "%@ 님을 차단했어요.")
  }
  /// 설정 탭 > 설정 >
  /// 차단한 사용자에서 해제할 수 있어요.
  public static let crewBlockConfirmGuide = L10n.tr("Localizable", "crew_block_confirm_guide", fallback: "설정 탭 > 설정 >\n차단한 사용자에서 해제할 수 있어요.")
  /// 댓글
  public static let crewBlockConfirmLeaderComment = L10n.tr("Localizable", "crew_block_confirm_leader_comment", fallback: "댓글")
  /// 이미 참가한 크루는 그대로 볼 수 있어요.
  public static let crewBlockConfirmLeaderJoined = L10n.tr("Localizable", "crew_block_confirm_leader_joined", fallback: "이미 참가한 크루는 그대로 볼 수 있어요.")
  /// 차단하면 이 크루장의 모집 글
  public static let crewBlockConfirmLeaderPost = L10n.tr("Localizable", "crew_block_confirm_leader_post", fallback: "차단하면 이 크루장의 모집 글")
  /// 리뷰가 보이지 않아요.
  public static let crewBlockConfirmLeaderReview = L10n.tr("Localizable", "crew_block_confirm_leader_review", fallback: "리뷰가 보이지 않아요.")
  /// %@ 님을 차단할까요?
  public static func crewBlockConfirmTitle(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_block_confirm_title", String(describing: p1), fallback: "%@ 님을 차단할까요?")
  }
  /// 차단하면 이 사용자의
  /// 댓글과 리뷰가 보이지 않아요.
  public static let crewBlockConfirmUser = L10n.tr("Localizable", "crew_block_confirm_user", fallback: "차단하면 이 사용자의\n댓글과 리뷰가 보이지 않아요.")
  /// %@ 차단
  public static func crewBlockedDate(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_blocked_date", String(describing: p1), fallback: "%@ 차단")
  }
  /// 차단한 사용자가 없어요.
  public static let crewBlockedEmpty = L10n.tr("Localizable", "crew_blocked_empty", fallback: "차단한 사용자가 없어요.")
  /// 차단을 해제하면
  /// 이 사용자의 댓글과 리뷰가 다시 보여요.
  public static let crewBlockedGuide = L10n.tr("Localizable", "crew_blocked_guide", fallback: "차단을 해제하면\n이 사용자의 댓글과 리뷰가 다시 보여요.")
  /// 차단한 사용자
  public static let crewBlockedTitle = L10n.tr("Localizable", "crew_blocked_title", fallback: "차단한 사용자")
  /// %@ 님의 차단을 해제했어요.
  public static func crewBlockedToast(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_blocked_toast", String(describing: p1), fallback: "%@ 님의 차단을 해제했어요.")
  }
  /// 차단 해제
  public static let crewBlockedUnblock = L10n.tr("Localizable", "crew_blocked_unblock", fallback: "차단 해제")
  /// 알 수 없는 사용자
  public static let crewBlockedUnknown = L10n.tr("Localizable", "crew_blocked_unknown", fallback: "알 수 없는 사용자")
  /// 아직 결제하지 않아 바로 취소돼요.
  public static let crewCancelApplyDesc = L10n.tr("Localizable", "crew_cancel_apply_desc", fallback: "아직 결제하지 않아 바로 취소돼요.")
  /// 신청을 취소했어요.
  public static let crewCancelApplyDoneToast = L10n.tr("Localizable", "crew_cancel_apply_done_toast", fallback: "신청을 취소했어요.")
  /// 신청을 취소할까요?
  public static let crewCancelApplyTitle = L10n.tr("Localizable", "crew_cancel_apply_title", fallback: "신청을 취소할까요?")
  /// %@을
  /// 결제수단으로 돌려드려요.
  public static func crewCancelConfirmDesc(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_cancel_confirm_desc", String(describing: p1), fallback: "%@을\n결제수단으로 돌려드려요.")
  }
  /// 환불 없이 참가가 취소돼요.
  public static let crewCancelConfirmNoneDesc = L10n.tr("Localizable", "crew_cancel_confirm_none_desc", fallback: "환불 없이 참가가 취소돼요.")
  /// %@를 포인트로 돌려드려요.
  public static func crewCancelConfirmPointDesc(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_cancel_confirm_point_desc", String(describing: p1), fallback: "%@를 포인트로 돌려드려요.")
  }
  /// 참가를 취소할까요?
  public static let crewCancelConfirmTitle = L10n.tr("Localizable", "crew_cancel_confirm_title", fallback: "참가를 취소할까요?")
  /// 참가를 취소했어요.
  public static let crewCancelDoneToast = L10n.tr("Localizable", "crew_cancel_done_toast", fallback: "참가를 취소했어요.")
  /// 취소 수수료
  public static let crewCancelFee = L10n.tr("Localizable", "crew_cancel_fee", fallback: "취소 수수료")
  /// 취소 수수료는 쓴 포인트에서 먼저 빠지고
  public static let crewCancelFeeGuideFirst = L10n.tr("Localizable", "crew_cancel_fee_guide_first", fallback: "취소 수수료는 쓴 포인트에서 먼저 빠지고")
  /// 나머지를 결제수단으로 돌려드려요.
  public static let crewCancelFeeGuideSecond = L10n.tr("Localizable", "crew_cancel_fee_guide_second", fallback: "나머지를 결제수단으로 돌려드려요.")
  /// 결제
  public static let crewCancelPaid = L10n.tr("Localizable", "crew_cancel_paid", fallback: "결제")
  /// 환불 기준
  public static let crewCancelPolicy = L10n.tr("Localizable", "crew_cancel_policy", fallback: "환불 기준")
  /// 기타
  public static let crewCancelReasonEtc = L10n.tr("Localizable", "crew_cancel_reason_etc", fallback: "기타")
  /// 30분 안에 결제하지 않아
  /// 신청이 취소됐어요.
  public static let crewCancelReasonExpired = L10n.tr("Localizable", "crew_cancel_reason_expired", fallback: "30분 안에 결제하지 않아\n신청이 취소됐어요.")
  /// 성사 기준 %@명이 모이지 않아
  /// 크루가 취소됐어요.
  public static func crewCancelReasonFailed(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_cancel_reason_failed", String(describing: p1), fallback: "성사 기준 %@명이 모이지 않아\n크루가 취소됐어요.")
  }
  /// 크루장 사정으로 크루가 취소됐어요.
  public static let crewCancelReasonLeader = L10n.tr("Localizable", "crew_cancel_reason_leader", fallback: "크루장 사정으로 크루가 취소됐어요.")
  /// 취소 사유: %@
  public static func crewCancelReasonNote(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_cancel_reason_note", String(describing: p1), fallback: "취소 사유: %@")
  }
  /// 운영 사정으로 크루가 취소됐어요.
  public static let crewCancelReasonOperator = L10n.tr("Localizable", "crew_cancel_reason_operator", fallback: "운영 사정으로 크루가 취소됐어요.")
  /// 다른 크루에 참여해요
  public static let crewCancelReasonOtherCrew = L10n.tr("Localizable", "crew_cancel_reason_other_crew", fallback: "다른 크루에 참여해요")
  /// 취소 사유를 입력해주세요
  public static let crewCancelReasonPlaceholder = L10n.tr("Localizable", "crew_cancel_reason_placeholder", fallback: "취소 사유를 입력해주세요")
  /// 일정이 맞지 않아요
  public static let crewCancelReasonSchedule = L10n.tr("Localizable", "crew_cancel_reason_schedule", fallback: "일정이 맞지 않아요")
  /// 취소 사유 (선택)
  public static let crewCancelReasonTitle = L10n.tr("Localizable", "crew_cancel_reason_title", fallback: "취소 사유 (선택)")
  /// 환불 예정 금액
  public static let crewCancelRefundAmount = L10n.tr("Localizable", "crew_cancel_refund_amount", fallback: "환불 예정 금액")
  /// 참가비 %@의 %@%%
  public static func crewCancelRefundRate(_ p1: Any, _ p2: Any) -> String {
    return L10n.tr("Localizable", "crew_cancel_refund_rate", String(describing: p1), String(describing: p2), fallback: "참가비 %@의 %@%%")
  }
  /// 돌려받는 포인트
  public static let crewCancelReturnPoint = L10n.tr("Localizable", "crew_cancel_return_point", fallback: "돌려받는 포인트")
  /// 모집이 마감된 크루는 취소할 수 없어요.
  public static let crewCancelUnableDesc = L10n.tr("Localizable", "crew_cancel_unable_desc", fallback: "모집이 마감된 크루는 취소할 수 없어요.")
  /// 취소할 수 없어요
  public static let crewCancelUnableTitle = L10n.tr("Localizable", "crew_cancel_unable_title", fallback: "취소할 수 없어요")
  /// 직접 입력
  public static let crewCardDirectInput = L10n.tr("Localizable", "crew_card_direct_input", fallback: "직접 입력")
  /// 차단하기
  public static let crewCommentBlock = L10n.tr("Localizable", "crew_comment_block", fallback: "차단하기")
  /// 댓글을 쓸 수 없는 크루예요
  public static let crewCommentBlocked = L10n.tr("Localizable", "crew_comment_blocked", fallback: "댓글을 쓸 수 없는 크루예요")
  /// 삭제
  public static let crewCommentDelete = L10n.tr("Localizable", "crew_comment_delete", fallback: "삭제")
  /// 댓글을 삭제할까요?
  public static let crewCommentDeleteTitle = L10n.tr("Localizable", "crew_comment_delete_title", fallback: "댓글을 삭제할까요?")
  /// 삭제된 댓글이에요.
  public static let crewCommentDeleted = L10n.tr("Localizable", "crew_comment_deleted", fallback: "삭제된 댓글이에요.")
  /// 수정
  public static let crewCommentEdit = L10n.tr("Localizable", "crew_comment_edit", fallback: "수정")
  /// 댓글 수정
  public static let crewCommentEditing = L10n.tr("Localizable", "crew_comment_editing", fallback: "댓글 수정")
  /// 아직 댓글이 없어요.
  public static let crewCommentEmpty = L10n.tr("Localizable", "crew_comment_empty", fallback: "아직 댓글이 없어요.")
  /// 신고로 가려진 댓글이에요.
  public static let crewCommentHidden = L10n.tr("Localizable", "crew_comment_hidden", fallback: "신고로 가려진 댓글이에요.")
  /// 답글 달기
  public static let crewCommentReply = L10n.tr("Localizable", "crew_comment_reply", fallback: "답글 달기")
  /// 답글을 입력해주세요
  public static let crewCommentReplyPlaceholder = L10n.tr("Localizable", "crew_comment_reply_placeholder", fallback: "답글을 입력해주세요")
  /// %@ 님에게 답글
  public static func crewCommentReplyTo(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_comment_reply_to", String(describing: p1), fallback: "%@ 님에게 답글")
  }
  /// 신고하기
  public static let crewCommentReport = L10n.tr("Localizable", "crew_comment_report", fallback: "신고하기")
  /// 저장
  public static let crewCommentSave = L10n.tr("Localizable", "crew_comment_save", fallback: "저장")
  /// 등록
  public static let crewCommentSubmit = L10n.tr("Localizable", "crew_comment_submit", fallback: "등록")
  /// 전체보기
  public static let crewCommentViewAll = L10n.tr("Localizable", "crew_comment_view_all", fallback: "전체보기")
  /// 저장
  public static let crewCommonSave = L10n.tr("Localizable", "crew_common_save", fallback: "저장")
  /// 신고가 접수됐어요.
  public static let crewContentReportDone = L10n.tr("Localizable", "crew_content_report_done", fallback: "신고가 접수됐어요.")
  /// 이미 신고한 내용이에요.
  public static let crewContentReportDuplicated = L10n.tr("Localizable", "crew_content_report_duplicated", fallback: "이미 신고한 내용이에요.")
  /// 신고 사유를 입력해주세요
  public static let crewContentReportEtcPlaceholder = L10n.tr("Localizable", "crew_content_report_etc_placeholder", fallback: "신고 사유를 입력해주세요")
  /// 욕설/비하
  public static let crewContentReportReasonAbuse = L10n.tr("Localizable", "crew_content_report_reason_abuse", fallback: "욕설/비하")
  /// 기타
  public static let crewContentReportReasonEtc = L10n.tr("Localizable", "crew_content_report_reason_etc", fallback: "기타")
  /// 음란/불법 정보
  public static let crewContentReportReasonIllegal = L10n.tr("Localizable", "crew_content_report_reason_illegal", fallback: "음란/불법 정보")
  /// 개인정보 노출
  public static let crewContentReportReasonPrivacy = L10n.tr("Localizable", "crew_content_report_reason_privacy", fallback: "개인정보 노출")
  /// 스팸/광고
  public static let crewContentReportReasonSpam = L10n.tr("Localizable", "crew_content_report_reason_spam", fallback: "스팸/광고")
  /// %@ 남음
  public static func crewCountdownPayment(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_countdown_payment", String(describing: p1), fallback: "%@ 남음")
  }
  /// %d개 추가
  public static func crewCreateAddCount(_ p1: Int) -> String {
    return L10n.tr("Localizable", "crew_create_add_count", p1, fallback: "%d개 추가")
  }
  /// 자동
  public static let crewCreateAuto = L10n.tr("Localizable", "crew_create_auto", fallback: "자동")
  /// 찜한 물건으로 자동 입력했어요.
  public static let crewCreateAutoFilled = L10n.tr("Localizable", "crew_create_auto_filled", fallback: "찜한 물건으로 자동 입력했어요.")
  /// 되돌리기
  public static let crewCreateAutoRevert = L10n.tr("Localizable", "crew_create_auto_revert", fallback: "되돌리기")
  /// 정원의 50%%인 %d명 이상이 모이면 크루가 성사돼요.
  public static func crewCreateCapacityHelp(_ p1: Int) -> String {
    return L10n.tr("Localizable", "crew_create_capacity_help", p1, fallback: "정원의 50%%인 %d명 이상이 모이면 크루가 성사돼요.")
  }
  /// 날짜를 선택해 주세요.
  public static let crewCreateDatePlaceholder = L10n.tr("Localizable", "crew_create_date_placeholder", fallback: "날짜를 선택해 주세요.")
  /// 가장 빠른 매각기일인 %@ 전으로 제안했어요.
  public static func crewCreateDateSuggested(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_create_date_suggested", String(describing: p1), fallback: "가장 빠른 매각기일인 %@ 전으로 제안했어요.")
  }
  /// 삭제
  public static let crewCreateDelete = L10n.tr("Localizable", "crew_create_delete", fallback: "삭제")
  /// 삭제한 크루는 되돌릴 수 없어요.
  public static let crewCreateDeleteDesc = L10n.tr("Localizable", "crew_create_delete_desc", fallback: "삭제한 크루는 되돌릴 수 없어요.")
  /// 작성 중인 크루를 삭제할까요?
  public static let crewCreateDeleteTitle = L10n.tr("Localizable", "crew_create_delete_title", fallback: "작성 중인 크루를 삭제할까요?")
  /// 작성 중인 크루를 삭제했어요.
  public static let crewCreateDeleted = L10n.tr("Localizable", "crew_create_deleted", fallback: "작성 중인 크루를 삭제했어요.")
  /// 어떤 크루인지 소개해 주세요.
  public static let crewCreateDescriptionPlaceholder = L10n.tr("Localizable", "crew_create_description_placeholder", fallback: "어떤 크루인지 소개해 주세요.")
  /// 임시저장했어요.
  public static let crewCreateDraftSaved = L10n.tr("Localizable", "crew_create_draft_saved", fallback: "임시저장했어요.")
  /// 같은 날 시간이 겹치는 내 크루가 있어요.
  public static let crewCreateErrorConflict = L10n.tr("Localizable", "crew_create_error_conflict", fallback: "같은 날 시간이 겹치는 내 크루가 있어요.")
  /// 모집 기간과 대상 물건을 다시 확인해 주세요.
  public static let crewCreateErrorPublishDesc = L10n.tr("Localizable", "crew_create_error_publish_desc", fallback: "모집 기간과 대상 물건을 다시 확인해 주세요.")
  /// 모집을 시작할 수 없어요
  public static let crewCreateErrorPublishTitle = L10n.tr("Localizable", "crew_create_error_publish_title", fallback: "모집을 시작할 수 없어요")
  /// 모집 마감은 임장일 전이어야 해요.
  public static let crewCreateErrorRecruitEnd = L10n.tr("Localizable", "crew_create_error_recruit_end", fallback: "모집 마감은 임장일 전이어야 해요.")
  /// 모집 기간은 3~30일로 정해 주세요.
  public static let crewCreateErrorRecruitPeriod = L10n.tr("Localizable", "crew_create_error_recruit_period", fallback: "모집 기간은 3~30일로 정해 주세요.")
  /// 모집 시작 예약은 오늘부터 30일 안으로 정해 주세요.
  public static let crewCreateErrorReserve = L10n.tr("Localizable", "crew_create_error_reserve", fallback: "모집 시작 예약은 오늘부터 30일 안으로 정해 주세요.")
  /// 끝나는 시간은 시작 시간보다 늦어야 해요.
  public static let crewCreateErrorTime = L10n.tr("Localizable", "crew_create_error_time", fallback: "끝나는 시간은 시작 시간보다 늦어야 해요.")
  /// 나가기
  public static let crewCreateExitConfirm = L10n.tr("Localizable", "crew_create_exit_confirm", fallback: "나가기")
  /// 임시저장하지 않은 내용은 사라져요.
  public static let crewCreateExitDesc = L10n.tr("Localizable", "crew_create_exit_desc", fallback: "임시저장하지 않은 내용은 사라져요.")
  /// 크루 만들기를 그만할까요?
  public static let crewCreateExitTitle = L10n.tr("Localizable", "crew_create_exit_title", fallback: "크루 만들기를 그만할까요?")
  /// 결제 없이 참가가 확정돼요.
  public static let crewCreateFeeHelpConfirm = L10n.tr("Localizable", "crew_create_fee_help_confirm", fallback: "결제 없이 참가가 확정돼요.")
  /// 참가비를 0원으로 하면 무료 크루가 되고
  public static let crewCreateFeeHelpFree = L10n.tr("Localizable", "crew_create_fee_help_free", fallback: "참가비를 0원으로 하면 무료 크루가 되고")
  /// 분석할 내용 (중복 선택 가능)
  public static let crewCreateFieldAnalysis = L10n.tr("Localizable", "crew_create_field_analysis", fallback: "분석할 내용 (중복 선택 가능)")
  /// 정원
  public static let crewCreateFieldCapacity = L10n.tr("Localizable", "crew_create_field_capacity", fallback: "정원")
  /// 임장일
  public static let crewCreateFieldDate = L10n.tr("Localizable", "crew_create_field_date", fallback: "임장일")
  /// 크루 소개
  public static let crewCreateFieldDescription = L10n.tr("Localizable", "crew_create_field_description", fallback: "크루 소개")
  /// 참가비
  public static let crewCreateFieldFee = L10n.tr("Localizable", "crew_create_field_fee", fallback: "참가비")
  /// 크루장 소개
  public static let crewCreateFieldLeaderIntro = L10n.tr("Localizable", "crew_create_field_leader_intro", fallback: "크루장 소개")
  /// 모임 장소
  public static let crewCreateFieldMeetingPlace = L10n.tr("Localizable", "crew_create_field_meeting_place", fallback: "모임 장소")
  /// 준비사항
  public static let crewCreateFieldNotice = L10n.tr("Localizable", "crew_create_field_notice", fallback: "준비사항")
  /// 모집 마감
  public static let crewCreateFieldRecruitEnd = L10n.tr("Localizable", "crew_create_field_recruit_end", fallback: "모집 마감")
  /// 모집 시작
  public static let crewCreateFieldRecruitStart = L10n.tr("Localizable", "crew_create_field_recruit_start", fallback: "모집 시작")
  /// 지역
  public static let crewCreateFieldRegion = L10n.tr("Localizable", "crew_create_field_region", fallback: "지역")
  /// 임장 시간
  public static let crewCreateFieldTime = L10n.tr("Localizable", "crew_create_field_time", fallback: "임장 시간")
  /// 제목
  public static let crewCreateFieldTitle = L10n.tr("Localizable", "crew_create_field_title", fallback: "제목")
  /// 찜한 물건
  public static let crewCreateInterestCount = L10n.tr("Localizable", "crew_create_interest_count", fallback: "찜한 물건")
  /// 찜한 물건이 없어요.
  public static let crewCreateInterestEmpty = L10n.tr("Localizable", "crew_create_interest_empty", fallback: "찜한 물건이 없어요.")
  /// 불러오기
  public static let crewCreateIntroLoad = L10n.tr("Localizable", "crew_create_intro_load", fallback: "불러오기")
  /// 소개를 쓴 크루가 없어요.
  public static let crewCreateIntroPreviousEmpty = L10n.tr("Localizable", "crew_create_intro_previous_empty", fallback: "소개를 쓴 크루가 없어요.")
  /// 이전 크루
  public static let crewCreateIntroTabPrevious = L10n.tr("Localizable", "crew_create_intro_tab_previous", fallback: "이전 크루")
  /// 소개 템플릿
  public static let crewCreateIntroTabTemplate = L10n.tr("Localizable", "crew_create_intro_tab_template", fallback: "소개 템플릿")
  /// 저장한 소개 템플릿이 없어요.
  public static let crewCreateIntroTemplateEmpty = L10n.tr("Localizable", "crew_create_intro_template_empty", fallback: "저장한 소개 템플릿이 없어요.")
  /// 소개 불러오기
  public static let crewCreateIntroTitle = L10n.tr("Localizable", "crew_create_intro_title", fallback: "소개 불러오기")
  /// 템플릿 불러오기로 크루장 소개를 넣을 수 있어요.
  public static let crewCreateLeaderIntroEmpty = L10n.tr("Localizable", "crew_create_leader_intro_empty", fallback: "템플릿 불러오기로 크루장 소개를 넣을 수 있어요.")
  /// %d개 불러오기
  public static func crewCreateLoadCount(_ p1: Int) -> String {
    return L10n.tr("Localizable", "crew_create_load_count", p1, fallback: "%d개 불러오기")
  }
  /// 찜한 물건 불러오기
  public static let crewCreateLoadInterest = L10n.tr("Localizable", "crew_create_load_interest", fallback: "찜한 물건 불러오기")
  /// 템플릿 불러오기
  public static let crewCreateLoadTemplate = L10n.tr("Localizable", "crew_create_load_template", fallback: "템플릿 불러오기")
  /// 모임 장소를 입력해 주세요.
  public static let crewCreateMeetingPlacePlaceholder = L10n.tr("Localizable", "crew_create_meeting_place_placeholder", fallback: "모임 장소를 입력해 주세요.")
  /// 다음
  public static let crewCreateNext = L10n.tr("Localizable", "crew_create_next", fallback: "다음")
  /// 예) 편한 신발과 보조배터리
  public static let crewCreateNoticePlaceholder = L10n.tr("Localizable", "crew_create_notice_placeholder", fallback: "예) 편한 신발과 보조배터리")
  /// 참가가 확정된 크루원에게만 공개돼요.
  public static let crewCreatePrivateHelp = L10n.tr("Localizable", "crew_create_private_help", fallback: "참가가 확정된 크루원에게만 공개돼요.")
  /// 모집 시작하기
  public static let crewCreatePublish = L10n.tr("Localizable", "crew_create_publish", fallback: "모집 시작하기")
  /// 모집을 시작했어요.
  public static let crewCreatePublished = L10n.tr("Localizable", "crew_create_published", fallback: "모집을 시작했어요.")
  /// 임장일 전에 마감돼야 해요.
  public static let crewCreateRecruitEndHelpBefore = L10n.tr("Localizable", "crew_create_recruit_end_help_before", fallback: "임장일 전에 마감돼야 해요.")
  /// 모집 기간은 3~30일로 정할 수 있고
  public static let crewCreateRecruitEndHelpPeriod = L10n.tr("Localizable", "crew_create_recruit_end_help_period", fallback: "모집 기간은 3~30일로 정할 수 있고")
  /// 바로 시작
  public static let crewCreateRecruitNow = L10n.tr("Localizable", "crew_create_recruit_now", fallback: "바로 시작")
  /// 예약
  public static let crewCreateRecruitReserve = L10n.tr("Localizable", "crew_create_recruit_reserve", fallback: "예약")
  /// 예약하면 모집 시작 전까지 모집예정으로 노출돼요.
  public static let crewCreateRecruitReserveHelp = L10n.tr("Localizable", "crew_create_recruit_reserve_help", fallback: "예약하면 모집 시작 전까지 모집예정으로 노출돼요.")
  /// 모집 시작일을 선택해 주세요.
  public static let crewCreateRecruitStartPlaceholder = L10n.tr("Localizable", "crew_create_recruit_start_placeholder", fallback: "모집 시작일을 선택해 주세요.")
  /// 지역을 선택해 주세요.
  public static let crewCreateRegionPlaceholder = L10n.tr("Localizable", "crew_create_region_placeholder", fallback: "지역을 선택해 주세요.")
  /// 물건 요약 다시 넣기
  public static let crewCreateReinsertSummary = L10n.tr("Localizable", "crew_create_reinsert_summary", fallback: "물건 요약 다시 넣기")
  /// 길게 눌러 순서를 바꿀 수 있어요.
  public static let crewCreateReorderHint = L10n.tr("Localizable", "crew_create_reorder_hint", fallback: "길게 눌러 순서를 바꿀 수 있어요.")
  /// 임시저장
  public static let crewCreateSaveDraft = L10n.tr("Localizable", "crew_create_save_draft", fallback: "임시저장")
  /// 검색 결과
  public static let crewCreateSearchCount = L10n.tr("Localizable", "crew_create_search_count", fallback: "검색 결과")
  /// 검색 결과가 없어요.
  public static let crewCreateSearchEmpty = L10n.tr("Localizable", "crew_create_search_empty", fallback: "검색 결과가 없어요.")
  /// 물건 이름이나 주소로 검색해 보세요.
  public static let crewCreateSearchPlaceholder = L10n.tr("Localizable", "crew_create_search_placeholder", fallback: "물건 이름이나 주소로 검색해 보세요.")
  /// 물건 검색
  public static let crewCreateSearchProperty = L10n.tr("Localizable", "crew_create_search_property", fallback: "물건 검색")
  /// %d/%d 선택
  public static func crewCreateSelectCount(_ p1: Int, _ p2: Int) -> String {
    return L10n.tr("Localizable", "crew_create_select_count", p1, p2, fallback: "%d/%d 선택")
  }
  /// 선택한 물건
  public static let crewCreateSelected = L10n.tr("Localizable", "crew_create_selected", fallback: "선택한 물건")
  /// 대상 물건
  public static let crewCreateTarget = L10n.tr("Localizable", "crew_create_target", fallback: "대상 물건")
  /// 대상 물건은 10개까지 고를 수 있어요.
  public static let crewCreateTargetLimit = L10n.tr("Localizable", "crew_create_target_limit", fallback: "대상 물건은 10개까지 고를 수 있어요.")
  /// 최대 10개
  public static let crewCreateTargetMax = L10n.tr("Localizable", "crew_create_target_max", fallback: "최대 10개")
  /// 그 밖의 임장 대상
  public static let crewCreateTargetNote = L10n.tr("Localizable", "crew_create_target_note", fallback: "그 밖의 임장 대상")
  /// 경매 물건이 아닌 일반 물건이나 지역은 직접 적어주세요.
  public static let crewCreateTargetNoteHelpDirect = L10n.tr("Localizable", "crew_create_target_note_help_direct", fallback: "경매 물건이 아닌 일반 물건이나 지역은 직접 적어주세요.")
  /// 경매 물건 없이 직접 입력만 해도 돼요.
  public static let crewCreateTargetNoteHelpOnly = L10n.tr("Localizable", "crew_create_target_note_help_only", fallback: "경매 물건 없이 직접 입력만 해도 돼요.")
  /// 예) 봉천역 역세권 신축 빌라 2곳
  public static let crewCreateTargetNotePlaceholder = L10n.tr("Localizable", "crew_create_target_note_placeholder", fallback: "예) 봉천역 역세권 신축 빌라 2곳")
  /// 크루 만들기
  public static let crewCreateTitle = L10n.tr("Localizable", "crew_create_title", fallback: "크루 만들기")
  /// 크루 제목을 입력해 주세요.
  public static let crewCreateTitlePlaceholder = L10n.tr("Localizable", "crew_create_title_placeholder", fallback: "크루 제목을 입력해 주세요.")
  /// 명
  public static let crewCreateUnitPeople = L10n.tr("Localizable", "crew_create_unit_people", fallback: "명")
  /// 원
  public static let crewCreateUnitWon = L10n.tr("Localizable", "crew_create_unit_won", fallback: "원")
  /// 주소를 복사했어요.
  public static let crewDetailAddressCopied = L10n.tr("Localizable", "crew_detail_address_copied", fallback: "주소를 복사했어요.")
  /// 참가 확정 후 공개
  public static let crewDetailAfterConfirm = L10n.tr("Localizable", "crew_detail_after_confirm", fallback: "참가 확정 후 공개")
  /// 분석할 내용
  public static let crewDetailAnalysis = L10n.tr("Localizable", "crew_detail_analysis", fallback: "분석할 내용")
  /// 댓글을 작성해주세요
  public static let crewDetailCommentPlaceholder = L10n.tr("Localizable", "crew_detail_comment_placeholder", fallback: "댓글을 작성해주세요")
  /// 주소 복사
  public static let crewDetailCopyAddress = L10n.tr("Localizable", "crew_detail_copy_address", fallback: "주소 복사")
  /// 크루장
  public static let crewDetailLeader = L10n.tr("Localizable", "crew_detail_leader", fallback: "크루장")
  /// 신건
  public static let crewDetailNewSale = L10n.tr("Localizable", "crew_detail_new_sale", fallback: "신건")
  /// 공지
  public static let crewDetailNotice = L10n.tr("Localizable", "crew_detail_notice", fallback: "공지")
  /// 오픈 알림을 취소했어요.
  public static let crewDetailOpenAlarmOff = L10n.tr("Localizable", "crew_detail_open_alarm_off", fallback: "오픈 알림을 취소했어요.")
  /// 모집이 시작되면 알려드릴게요.
  public static let crewDetailOpenAlarmOn = L10n.tr("Localizable", "crew_detail_open_alarm_on", fallback: "모집이 시작되면 알려드릴게요.")
  /// 모임 장소
  public static let crewDetailPlace = L10n.tr("Localizable", "crew_detail_place", fallback: "모임 장소")
  /// 준비사항
  public static let crewDetailPreparation = L10n.tr("Localizable", "crew_detail_preparation", fallback: "준비사항")
  /// 대상 물건 %@곳 (방문 순서)
  public static func crewDetailPropertySummary(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_detail_property_summary", String(describing: p1), fallback: "대상 물건 %@곳 (방문 순서)")
  }
  /// 모집 기간
  public static let crewDetailRecruitPeriod = L10n.tr("Localizable", "crew_detail_recruit_period", fallback: "모집 기간")
  /// 임장이 끝나면 보고서가 등록돼요.
  public static let crewDetailReportEmpty = L10n.tr("Localizable", "crew_detail_report_empty", fallback: "임장이 끝나면 보고서가 등록돼요.")
  /// 정가
  public static let crewDetailReportListPrice = L10n.tr("Localizable", "crew_detail_report_list_price", fallback: "정가")
  /// 크루원만 공개한 보고서 %@개가 있어요.
  public static func crewDetailReportLockedDesc(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_detail_report_locked_desc", String(describing: p1), fallback: "크루원만 공개한 보고서 %@개가 있어요.")
  }
  /// 크루원만 공개한 보고서 %@개는
  /// 이 크루 크루원만 볼 수 있어요.
  public static func crewDetailReportLockedGuest(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_detail_report_locked_guest", String(describing: p1), fallback: "크루원만 공개한 보고서 %@개는\n이 크루 크루원만 볼 수 있어요.")
  }
  /// 내 보고서를 제출하면 볼 수 있어요.
  public static let crewDetailReportLockedTitle = L10n.tr("Localizable", "crew_detail_report_locked_title", fallback: "내 보고서를 제출하면 볼 수 있어요.")
  /// 크루원 할인가
  public static let crewDetailReportMemberPrice = L10n.tr("Localizable", "crew_detail_report_member_price", fallback: "크루원 할인가")
  /// 크루원 보고서 %@
  public static func crewDetailReportMembers(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_detail_report_members", String(describing: p1), fallback: "크루원 보고서 %@")
  }
  /// 내 보고서
  public static let crewDetailReportMine = L10n.tr("Localizable", "crew_detail_report_mine", fallback: "내 보고서")
  /// 아직 올라온 보고서가 없어요.
  public static let crewDetailReportNone = L10n.tr("Localizable", "crew_detail_report_none", fallback: "아직 올라온 보고서가 없어요.")
  /// 아직 제출하지 않았어요
  public static let crewDetailReportNotSubmitted = L10n.tr("Localizable", "crew_detail_report_not_submitted", fallback: "아직 제출하지 않았어요")
  /// %@ 적립
  public static func crewDetailReportRewardDone(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_detail_report_reward_done", String(describing: p1), fallback: "%@ 적립")
  }
  /// 성사 기준
  public static let crewDetailRequired = L10n.tr("Localizable", "crew_detail_required", fallback: "성사 기준")
  /// 매각 %@
  public static func crewDetailSaleDate(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_detail_sale_date", String(describing: p1), fallback: "매각 %@")
  }
  /// 댓글
  public static let crewDetailTabComment = L10n.tr("Localizable", "crew_detail_tab_comment", fallback: "댓글")
  /// 크루 소개
  public static let crewDetailTabIntro = L10n.tr("Localizable", "crew_detail_tab_intro", fallback: "크루 소개")
  /// 대상 물건
  public static let crewDetailTabProperty = L10n.tr("Localizable", "crew_detail_tab_property", fallback: "대상 물건")
  /// 보고서
  public static let crewDetailTabReport = L10n.tr("Localizable", "crew_detail_tab_report", fallback: "보고서")
  /// 그 밖의 임장 대상
  public static let crewDetailTargetNote = L10n.tr("Localizable", "crew_detail_target_note", fallback: "그 밖의 임장 대상")
  /// 방문 순서대로
  public static let crewDetailVisitOrder = L10n.tr("Localizable", "crew_detail_visit_order", fallback: "방문 순서대로")
  /// 크루원 %@/%@명
  public static func crewFormatCrewMember(_ p1: Any, _ p2: Any) -> String {
    return L10n.tr("Localizable", "crew_format_crew_member", String(describing: p1), String(describing: p2), fallback: "크루원 %@/%@명")
  }
  /// %@시간 전
  public static func crewFormatHoursAgo(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_format_hours_ago", String(describing: p1), fallback: "%@시간 전")
  }
  /// 방금
  public static let crewFormatJustNow = L10n.tr("Localizable", "crew_format_just_now", fallback: "방금")
  /// %@분 전
  public static func crewFormatMinutesAgo(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_format_minutes_ago", String(describing: p1), fallback: "%@분 전")
  }
  /// %@명 참여
  public static func crewFormatParticipated(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_format_participated", String(describing: p1), fallback: "%@명 참여")
  }
  /// %@명
  public static func crewFormatPeople(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_format_people", String(describing: p1), fallback: "%@명")
  }
  /// %@P
  public static func crewFormatPoint(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_format_point", String(describing: p1), fallback: "%@P")
  }
  /// %@~%@
  public static func crewFormatRange(_ p1: Any, _ p2: Any) -> String {
    return L10n.tr("Localizable", "crew_format_range", String(describing: p1), String(describing: p2), fallback: "%@~%@")
  }
  /// %@(%@%%)
  public static func crewFormatRefundRate(_ p1: Any, _ p2: Any) -> String {
    return L10n.tr("Localizable", "crew_format_refund_rate", String(describing: p1), String(describing: p2), fallback: "%@(%@%%)")
  }
  /// %@과 %@
  public static func crewFormatRefundWithPoint(_ p1: Any, _ p2: Any) -> String {
    return L10n.tr("Localizable", "crew_format_refund_with_point", String(describing: p1), String(describing: p2), fallback: "%@과 %@")
  }
  /// 어제
  public static let crewFormatYesterday = L10n.tr("Localizable", "crew_format_yesterday", fallback: "어제")
  /// 크루
  public static let crewJoinCrew = L10n.tr("Localizable", "crew_join_crew", fallback: "크루")
  /// 모집이 마감되면 성사 여부를 알려드려요.
  public static let crewJoinDoneDesc = L10n.tr("Localizable", "crew_join_done_desc", fallback: "모집이 마감되면 성사 여부를 알려드려요.")
  /// 참가가 확정됐어요
  public static let crewJoinDoneTitle = L10n.tr("Localizable", "crew_join_done_title", fallback: "참가가 확정됐어요")
  /// 결제수단
  public static let crewJoinMethod = L10n.tr("Localizable", "crew_join_method", fallback: "결제수단")
  /// 내 크루 보기
  public static let crewJoinMyCrew = L10n.tr("Localizable", "crew_join_my_crew", fallback: "내 크루 보기")
  /// 공유하기
  public static let crewJoinShare = L10n.tr("Localizable", "crew_join_share", fallback: "공유하기")
  /// 신청일
  public static let crewLeaderApplicationDate = L10n.tr("Localizable", "crew_leader_application_date", fallback: "신청일")
  /// 크루장 승인을 기다리고 있어요.
  public static let crewLeaderApplicationPending = L10n.tr("Localizable", "crew_leader_application_pending", fallback: "크루장 승인을 기다리고 있어요.")
  /// 신청 내용
  public static let crewLeaderApplicationTitle = L10n.tr("Localizable", "crew_leader_application_title", fallback: "신청 내용")
  /// %@년
  public static func crewLeaderApplicationYears(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_leader_application_years", String(describing: p1), fallback: "%@년")
  }
  /// 추가
  public static let crewLeaderApplyAdd = L10n.tr("Localizable", "crew_leader_apply_add", fallback: "추가")
  /// 투자 경력
  public static let crewLeaderApplyCareer = L10n.tr("Localizable", "crew_leader_apply_career", fallback: "투자 경력")
  /// 년
  public static let crewLeaderApplyCareerUnit = L10n.tr("Localizable", "crew_leader_apply_career_unit", fallback: "년")
  /// 자격증
  public static let crewLeaderApplyCertification = L10n.tr("Localizable", "crew_leader_apply_certification", fallback: "자격증")
  /// 예) 공인중개사
  public static let crewLeaderApplyCertificationPlaceholder = L10n.tr("Localizable", "crew_leader_apply_certification_placeholder", fallback: "예) 공인중개사")
  /// 연락처
  public static let crewLeaderApplyContact = L10n.tr("Localizable", "crew_leader_apply_contact", fallback: "연락처")
  /// 연락처는 프로필에 공개되지 않아요.
  public static let crewLeaderApplyContactHelp = L10n.tr("Localizable", "crew_leader_apply_contact_help", fallback: "연락처는 프로필에 공개되지 않아요.")
  /// 이미 크루장 신청을 했어요.
  public static let crewLeaderApplyFailDuplicated = L10n.tr("Localizable", "crew_leader_apply_fail_duplicated", fallback: "이미 크루장 신청을 했어요.")
  /// 파일은 최대 5MB까지 올릴 수 있어요.
  public static let crewLeaderApplyFailFileSize = L10n.tr("Localizable", "crew_leader_apply_fail_file_size", fallback: "파일은 최대 5MB까지 올릴 수 있어요.")
  /// 입력한 내용을 다시 확인해주세요.
  public static let crewLeaderApplyFailInvalid = L10n.tr("Localizable", "crew_leader_apply_fail_invalid", fallback: "입력한 내용을 다시 확인해주세요.")
  /// 올릴 수 없는 이미지예요.
  public static let crewLeaderApplyFailNotImage = L10n.tr("Localizable", "crew_leader_apply_fail_not_image", fallback: "올릴 수 없는 이미지예요.")
  /// 포트폴리오는 PDF 파일만 올릴 수 있어요.
  public static let crewLeaderApplyFailNotPdf = L10n.tr("Localizable", "crew_leader_apply_fail_not_pdf", fallback: "포트폴리오는 PDF 파일만 올릴 수 있어요.")
  /// 제출하지 못했어요
  public static let crewLeaderApplyFailTitle = L10n.tr("Localizable", "crew_leader_apply_fail_title", fallback: "제출하지 못했어요")
  /// 잠시 후 다시 시도해주세요.
  public static let crewLeaderApplyFailUnknown = L10n.tr("Localizable", "crew_leader_apply_fail_unknown", fallback: "잠시 후 다시 시도해주세요.")
  /// 파일은 PDF로 업로드 가능하며 최대 5MB까지 가능합니다.
  public static let crewLeaderApplyFileRule = L10n.tr("Localizable", "crew_leader_apply_file_rule", fallback: "파일은 PDF로 업로드 가능하며 최대 5MB까지 가능합니다.")
  /// 파일 선택
  public static let crewLeaderApplyFileSelect = L10n.tr("Localizable", "crew_leader_apply_file_select", fallback: "파일 선택")
  /// 소개
  public static let crewLeaderApplyIntro = L10n.tr("Localizable", "crew_leader_apply_intro", fallback: "소개")
  /// 승인되면 대표 소개 템플릿으로 저장돼요.
  public static let crewLeaderApplyIntroHelp = L10n.tr("Localizable", "crew_leader_apply_intro_help", fallback: "승인되면 대표 소개 템플릿으로 저장돼요.")
  /// 크루원에게 보여줄 소개를 입력해주세요
  public static let crewLeaderApplyIntroPlaceholder = L10n.tr("Localizable", "crew_leader_apply_intro_placeholder", fallback: "크루원에게 보여줄 소개를 입력해주세요")
  /// 크루장 이름
  public static let crewLeaderApplyName = L10n.tr("Localizable", "crew_leader_apply_name", fallback: "크루장 이름")
  /// 크루장 이름을 입력해주세요
  public static let crewLeaderApplyNamePlaceholder = L10n.tr("Localizable", "crew_leader_apply_name_placeholder", fallback: "크루장 이름을 입력해주세요")
  /// (선택)
  public static let crewLeaderApplyOptional = L10n.tr("Localizable", "crew_leader_apply_optional", fallback: "(선택)")
  /// 포트폴리오
  public static let crewLeaderApplyPortfolio = L10n.tr("Localizable", "crew_leader_apply_portfolio", fallback: "포트폴리오")
  /// 직접 작성한 임장 보고서가 있다면 올려주세요.
  public static let crewLeaderApplyPortfolioHelp = L10n.tr("Localizable", "crew_leader_apply_portfolio_help", fallback: "직접 작성한 임장 보고서가 있다면 올려주세요.")
  /// 프로필 이미지
  public static let crewLeaderApplyProfileImage = L10n.tr("Localizable", "crew_leader_apply_profile_image", fallback: "프로필 이미지")
  /// 활동 지역
  public static let crewLeaderApplyRegion = L10n.tr("Localizable", "crew_leader_apply_region", fallback: "활동 지역")
  /// 선택 완료
  public static let crewLeaderApplyRegionDone = L10n.tr("Localizable", "crew_leader_apply_region_done", fallback: "선택 완료")
  /// SNS 링크
  public static let crewLeaderApplySns = L10n.tr("Localizable", "crew_leader_apply_sns", fallback: "SNS 링크")
  /// 링크 추가
  public static let crewLeaderApplySnsAdd = L10n.tr("Localizable", "crew_leader_apply_sns_add", fallback: "링크 추가")
  /// 블로그
  public static let crewLeaderApplySnsBlog = L10n.tr("Localizable", "crew_leader_apply_sns_blog", fallback: "블로그")
  /// 카페
  public static let crewLeaderApplySnsCafe = L10n.tr("Localizable", "crew_leader_apply_sns_cafe", fallback: "카페")
  /// 기타
  public static let crewLeaderApplySnsEtc = L10n.tr("Localizable", "crew_leader_apply_sns_etc", fallback: "기타")
  /// 인스타그램
  public static let crewLeaderApplySnsInstagram = L10n.tr("Localizable", "crew_leader_apply_sns_instagram", fallback: "인스타그램")
  /// http나 https로 시작하는 주소를 입력해주세요.
  public static let crewLeaderApplySnsInvalid = L10n.tr("Localizable", "crew_leader_apply_sns_invalid", fallback: "http나 https로 시작하는 주소를 입력해주세요.")
  /// 최대 10개
  public static let crewLeaderApplySnsMax = L10n.tr("Localizable", "crew_leader_apply_sns_max", fallback: "최대 10개")
  /// 주소를 입력해주세요
  public static let crewLeaderApplySnsUrlPlaceholder = L10n.tr("Localizable", "crew_leader_apply_sns_url_placeholder", fallback: "주소를 입력해주세요")
  /// 유튜브
  public static let crewLeaderApplySnsYoutube = L10n.tr("Localizable", "crew_leader_apply_sns_youtube", fallback: "유튜브")
  /// 제출하기
  public static let crewLeaderApplySubmit = L10n.tr("Localizable", "crew_leader_apply_submit", fallback: "제출하기")
  /// 크루장 신청
  public static let crewLeaderApplyTitle = L10n.tr("Localizable", "crew_leader_apply_title", fallback: "크루장 신청")
  /// 지금 바로 크루를 만들어보세요.
  public static let crewLeaderBannerApplyDesc = L10n.tr("Localizable", "crew_leader_banner_apply_desc", fallback: "지금 바로 크루를 만들어보세요.")
  /// 첫 크루를 만들어보세요.
  public static let crewLeaderBannerLeaderDesc = L10n.tr("Localizable", "crew_leader_banner_leader_desc", fallback: "첫 크루를 만들어보세요.")
  /// 크루장이 됐어요
  public static let crewLeaderBannerLeaderTitle = L10n.tr("Localizable", "crew_leader_banner_leader_title", fallback: "크루장이 됐어요")
  /// 영업일 5일 안에 알려드려요.
  public static let crewLeaderBannerPendingDesc = L10n.tr("Localizable", "crew_leader_banner_pending_desc", fallback: "영업일 5일 안에 알려드려요.")
  /// 크루장 승인을 기다리고 있어요
  public static let crewLeaderBannerPendingTitle = L10n.tr("Localizable", "crew_leader_banner_pending_title", fallback: "크루장 승인을 기다리고 있어요")
  /// 다시 신청
  public static let crewLeaderBannerReapply = L10n.tr("Localizable", "crew_leader_banner_reapply", fallback: "다시 신청")
  /// 크루장 신청이 반려됐어요
  public static let crewLeaderBannerRejectedTitle = L10n.tr("Localizable", "crew_leader_banner_rejected_title", fallback: "크루장 신청이 반려됐어요")
  /// 내가 만든 크루
  public static let crewLeaderCenterMyCrews = L10n.tr("Localizable", "crew_leader_center_my_crews", fallback: "내가 만든 크루")
  /// 소개는 소개 템플릿에서 고쳐요.
  public static let crewLeaderEditIntroHelp = L10n.tr("Localizable", "crew_leader_edit_intro_help", fallback: "소개는 소개 템플릿에서 고쳐요.")
  /// 프로필을 저장했어요.
  public static let crewLeaderEditSaved = L10n.tr("Localizable", "crew_leader_edit_saved", fallback: "프로필을 저장했어요.")
  /// 참가비에서 수수료 10%%를 뺀 금액을 매월 정산해 드려요.
  public static let crewLeaderGuideFeeDesc = L10n.tr("Localizable", "crew_leader_guide_fee_desc", fallback: "참가비에서 수수료 10%%를 뺀 금액을 매월 정산해 드려요.")
  /// 참가비 수익
  public static let crewLeaderGuideFeeTitle = L10n.tr("Localizable", "crew_leader_guide_fee_title", fallback: "참가비 수익")
  /// 신청 정보
  public static let crewLeaderGuideInfo = L10n.tr("Localizable", "crew_leader_guide_info", fallback: "신청 정보")
  /// 선택
  public static let crewLeaderGuideOptional = L10n.tr("Localizable", "crew_leader_guide_optional", fallback: "선택")
  /// 보고서 판매 금액의 90%%를 정산해 드려요.
  public static let crewLeaderGuideReportDesc = L10n.tr("Localizable", "crew_leader_guide_report_desc", fallback: "보고서 판매 금액의 90%%를 정산해 드려요.")
  /// 크루장 보고서 판매
  public static let crewLeaderGuideReportTitle = L10n.tr("Localizable", "crew_leader_guide_report_title", fallback: "크루장 보고서 판매")
  /// 필수
  public static let crewLeaderGuideRequired = L10n.tr("Localizable", "crew_leader_guide_required", fallback: "필수")
  /// 신청 후 영업일 5일 이내에 심사 결과를 알려드려요.
  public static let crewLeaderGuideReviewDesc = L10n.tr("Localizable", "crew_leader_guide_review_desc", fallback: "신청 후 영업일 5일 이내에 심사 결과를 알려드려요.")
  /// 심사 후 활동
  public static let crewLeaderGuideReviewTitle = L10n.tr("Localizable", "crew_leader_guide_review_title", fallback: "심사 후 활동")
  /// 크루장이 되면
  /// 임장크루를 모집할 수 있어요
  public static let crewLeaderGuideTitle = L10n.tr("Localizable", "crew_leader_guide_title", fallback: "크루장이 되면\n임장크루를 모집할 수 있어요")
  /// 운영 중인 크루가 없어요.
  public static let crewLeaderOperatingEmpty = L10n.tr("Localizable", "crew_leader_operating_empty", fallback: "운영 중인 크루가 없어요.")
  /// 운영 중인 크루 %@
  public static func crewLeaderOperatingTitle(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_leader_operating_title", String(describing: p1), fallback: "운영 중인 크루 %@")
  }
  /// 진행 크루
  public static let crewLeaderPublicCrewCount = L10n.tr("Localizable", "crew_leader_public_crew_count", fallback: "진행 크루")
  /// 완료된 임장이 없어요.
  public static let crewLeaderPublicEmptyCompleted = L10n.tr("Localizable", "crew_leader_public_empty_completed", fallback: "완료된 임장이 없어요.")
  /// 모집 중인 크루가 없어요.
  public static let crewLeaderPublicEmptyRecruiting = L10n.tr("Localizable", "crew_leader_public_empty_recruiting", fallback: "모집 중인 크루가 없어요.")
  /// 아직 받은 리뷰가 없어요.
  public static let crewLeaderPublicEmptyReview = L10n.tr("Localizable", "crew_leader_public_empty_review", fallback: "아직 받은 리뷰가 없어요.")
  /// 평점
  public static let crewLeaderPublicRating = L10n.tr("Localizable", "crew_leader_public_rating", fallback: "평점")
  /// 리뷰
  public static let crewLeaderPublicReview = L10n.tr("Localizable", "crew_leader_public_review", fallback: "리뷰")
  /// 완료된 임장
  public static let crewLeaderPublicTabCompleted = L10n.tr("Localizable", "crew_leader_public_tab_completed", fallback: "완료된 임장")
  /// 투자 %@년차
  public static func crewLeaderPublicYears(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_leader_public_years", String(describing: p1), fallback: "투자 %@년차")
  }
  /// %@건
  public static func crewLeaderReportCount(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_leader_report_count", String(describing: p1), fallback: "%@건")
  }
  /// 정가 %@보다 %@ 저렴해요.
  public static func crewLeaderReportDiscount(_ p1: Any, _ p2: Any) -> String {
    return L10n.tr("Localizable", "crew_leader_report_discount", String(describing: p1), String(describing: p2), fallback: "정가 %@보다 %@ 저렴해요.")
  }
  /// 다운로드
  public static let crewLeaderReportDownload = L10n.tr("Localizable", "crew_leader_report_download", fallback: "다운로드")
  /// 파일을 저장했어요.
  public static let crewLeaderReportDownloaded = L10n.tr("Localizable", "crew_leader_report_downloaded", fallback: "파일을 저장했어요.")
  /// 판매 중
  public static let crewLeaderReportOnSale = L10n.tr("Localizable", "crew_leader_report_on_sale", fallback: "판매 중")
  /// 열기
  public static let crewLeaderReportOpen = L10n.tr("Localizable", "crew_leader_report_open", fallback: "열기")
  /// 보고서 열기
  public static let crewLeaderReportOpenReport = L10n.tr("Localizable", "crew_leader_report_open_report", fallback: "보고서 열기")
  /// 앞 %@쪽 보기
  public static func crewLeaderReportPreviewPages(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_leader_report_preview_pages", String(describing: p1), fallback: "앞 %@쪽 보기")
  }
  /// 구매하기
  public static let crewLeaderReportPurchase = L10n.tr("Localizable", "crew_leader_report_purchase", fallback: "구매하기")
  /// 구매 후 전체 보고서 파일을
  /// 다운받으실 수 있습니다.
  public static let crewLeaderReportPurchaseGuide = L10n.tr("Localizable", "crew_leader_report_purchase_guide", fallback: "구매 후 전체 보고서 파일을\n다운받으실 수 있습니다.")
  /// 구매 완료
  public static let crewLeaderReportPurchased = L10n.tr("Localizable", "crew_leader_report_purchased", fallback: "구매 완료")
  /// 판매 금액
  public static let crewLeaderReportSalesAmount = L10n.tr("Localizable", "crew_leader_report_sales_amount", fallback: "판매 금액")
  /// 판매 금액의 90%%를 정산해 드려요.
  public static let crewLeaderReportSettlementGuide = L10n.tr("Localizable", "crew_leader_report_settlement_guide", fallback: "판매 금액의 90%%를 정산해 드려요.")
  /// 무단으로 배포하면
  /// 서비스 이용이 제한될 수 있어요.
  public static let crewLeaderReportWarning = L10n.tr("Localizable", "crew_leader_report_warning", fallback: "무단으로 배포하면\n서비스 이용이 제한될 수 있어요.")
  /// %@ 크루장 취소
  public static func crewManageCancelByLeader(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_manage_cancel_by_leader", String(describing: p1), fallback: "%@ 크루장 취소")
  }
  /// %@ 운영 사정 취소
  public static func crewManageCancelByOperator(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_manage_cancel_by_operator", String(describing: p1), fallback: "%@ 운영 사정 취소")
  }
  /// 결제 대기 중인 신청은 취소돼요.
  public static let crewManageCancelDescPending = L10n.tr("Localizable", "crew_manage_cancel_desc_pending", fallback: "결제 대기 중인 신청은 취소돼요.")
  /// 크루원에게는 전액 환불되고
  public static let crewManageCancelDescRefund = L10n.tr("Localizable", "crew_manage_cancel_desc_refund", fallback: "크루원에게는 전액 환불되고")
  /// 모집을 취소했어요.
  public static let crewManageCancelDone = L10n.tr("Localizable", "crew_manage_cancel_done", fallback: "모집을 취소했어요.")
  /// %@ 미성사
  public static func crewManageCancelFailed(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_manage_cancel_failed", String(describing: p1), fallback: "%@ 미성사")
  }
  /// 크루원에게 취소 알림을 보냈어요.
  public static let crewManageCancelNotified = L10n.tr("Localizable", "crew_manage_cancel_notified", fallback: "크루원에게 취소 알림을 보냈어요.")
  /// 모집을 취소할까요?
  public static let crewManageCancelTitle = L10n.tr("Localizable", "crew_manage_cancel_title", fallback: "모집을 취소할까요?")
  /// 임장 시작 후에 완료할 수 있어요
  public static let crewManageCompleteWait = L10n.tr("Localizable", "crew_manage_complete_wait", fallback: "임장 시작 후에 완료할 수 있어요")
  /// 임장 전날 0시부터는
  /// 운영팀 문의로만 바꿀 수 있어요.
  public static let crewManageLockDesc = L10n.tr("Localizable", "crew_manage_lock_desc", fallback: "임장 전날 0시부터는\n운영팀 문의로만 바꿀 수 있어요.")
  /// 지금은 수정할 수 없어요
  public static let crewManageLockTitle = L10n.tr("Localizable", "crew_manage_lock_title", fallback: "지금은 수정할 수 없어요")
  /// %@ 취소
  public static func crewManageMemberCancelled(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_manage_member_cancelled", String(describing: p1), fallback: "%@ 취소")
  }
  /// %@ 결제
  public static func crewManageMemberPaid(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_manage_member_paid", String(describing: p1), fallback: "%@ 결제")
  }
  /// %@ 환불
  public static func crewManageMemberRefund(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_manage_member_refund", String(describing: p1), fallback: "%@ 환불")
  }
  /// 환불 완료
  public static let crewManageMemberRefunded = L10n.tr("Localizable", "crew_manage_member_refunded", fallback: "환불 완료")
  /// 아직 크루원이 없어요.
  public static let crewManageMembersEmpty = L10n.tr("Localizable", "crew_manage_members_empty", fallback: "아직 크루원이 없어요.")
  /// 이 상태의 크루원이 없어요.
  public static let crewManageMembersFilterEmpty = L10n.tr("Localizable", "crew_manage_members_filter_empty", fallback: "이 상태의 크루원이 없어요.")
  /// 모집 취소
  public static let crewManageMenuCancel = L10n.tr("Localizable", "crew_manage_menu_cancel", fallback: "모집 취소")
  /// 공개 화면 보기
  public static let crewManageMenuPublic = L10n.tr("Localizable", "crew_manage_menu_public", fallback: "공개 화면 보기")
  /// 삭제한 공지는 되돌릴 수 없어요.
  public static let crewManageNoticeDeleteDesc = L10n.tr("Localizable", "crew_manage_notice_delete_desc", fallback: "삭제한 공지는 되돌릴 수 없어요.")
  /// 공지를 삭제할까요?
  public static let crewManageNoticeDeleteTitle = L10n.tr("Localizable", "crew_manage_notice_delete_title", fallback: "공지를 삭제할까요?")
  /// 공지를 삭제했어요.
  public static let crewManageNoticeDeleted = L10n.tr("Localizable", "crew_manage_notice_deleted", fallback: "공지를 삭제했어요.")
  /// 공지 작성
  public static let crewManageNoticeWrite = L10n.tr("Localizable", "crew_manage_notice_write", fallback: "공지 작성")
  /// 환불
  public static let crewManageRefund = L10n.tr("Localizable", "crew_manage_refund", fallback: "환불")
  /// 크루원 %@명 전액 환불
  public static func crewManageRefundAll(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_manage_refund_all", String(describing: p1), fallback: "크루원 %@명 전액 환불")
  }
  /// 환불한 크루원 없음
  public static let crewManageRefundNone = L10n.tr("Localizable", "crew_manage_refund_none", fallback: "환불한 크루원 없음")
  /// 모집 관리
  public static let crewManageTitle = L10n.tr("Localizable", "crew_manage_title", fallback: "모집 관리")
  /// 취소/환불
  public static let crewMycrewChipCancelled = L10n.tr("Localizable", "crew_mycrew_chip_cancelled", fallback: "취소/환불")
  /// 진행 중
  public static let crewMycrewChipInProgress = L10n.tr("Localizable", "crew_mycrew_chip_in_progress", fallback: "진행 중")
  /// 완료된 임장
  public static let crewMycrewCompleted = L10n.tr("Localizable", "crew_mycrew_completed", fallback: "완료된 임장")
  /// 취소/환불 내역이 없어요.
  public static let crewMycrewEmptyCancelled = L10n.tr("Localizable", "crew_mycrew_empty_cancelled", fallback: "취소/환불 내역이 없어요.")
  /// 완료된 임장이 없어요.
  public static let crewMycrewEmptyCompleted = L10n.tr("Localizable", "crew_mycrew_empty_completed", fallback: "완료된 임장이 없어요.")
  /// 진행 중인 크루가 없어요.
  public static let crewMycrewEmptyInProgress = L10n.tr("Localizable", "crew_mycrew_empty_in_progress", fallback: "진행 중인 크루가 없어요.")
  /// 크루장 보고서가 없어요.
  public static let crewMycrewEmptyLeaderReport = L10n.tr("Localizable", "crew_mycrew_empty_leader_report", fallback: "크루장 보고서가 없어요.")
  /// 올린 보고서가 없어요.
  public static let crewMycrewEmptyMyReport = L10n.tr("Localizable", "crew_mycrew_empty_my_report", fallback: "올린 보고서가 없어요.")
  /// 참여 중인 크루
  public static let crewMycrewInProgress = L10n.tr("Localizable", "crew_mycrew_in_progress", fallback: "참여 중인 크루")
  /// 크루장 보고서
  public static let crewMycrewLeaderReport = L10n.tr("Localizable", "crew_mycrew_leader_report", fallback: "크루장 보고서")
  /// 크루원 보고서 %@개도 모두 볼 수 있어요.
  public static func crewMycrewMemberReports(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_mycrew_member_reports", String(describing: p1), fallback: "크루원 보고서 %@개도 모두 볼 수 있어요.")
  }
  /// 올린 보고서
  public static let crewMycrewMyReport = L10n.tr("Localizable", "crew_mycrew_my_report", fallback: "올린 보고서")
  /// %@ 제출
  public static func crewMycrewReportSubmitted(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_mycrew_report_submitted", String(describing: p1), fallback: "%@ 제출")
  }
  /// 보고서를 제출해 %@가 적립됐어요.
  public static func crewMycrewRewardDone(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_mycrew_reward_done", String(describing: p1), fallback: "보고서를 제출해 %@가 적립됐어요.")
  }
  /// 보고서를 제출하면 %@가 적립돼요.
  public static func crewMycrewRewardPending(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_mycrew_reward_pending", String(describing: p1), fallback: "보고서를 제출하면 %@가 적립돼요.")
  }
  /// 참여한 크루
  public static let crewMycrewTabJoined = L10n.tr("Localizable", "crew_mycrew_tab_joined", fallback: "참여한 크루")
  /// 내 크루
  public static let crewMycrewTitle = L10n.tr("Localizable", "crew_mycrew_title", fallback: "내 크루")
  /// 참여 중 %@
  public static func crewMypageJoinedCount(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_mypage_joined_count", String(describing: p1), fallback: "참여 중 %@")
  }
  /// 처음 닉네임은 자동으로 만들어져요.
  public static let crewMypageNicknameAuto = L10n.tr("Localizable", "crew_mypage_nickname_auto", fallback: "처음 닉네임은 자동으로 만들어져요.")
  /// 이미 사용 중인 닉네임이에요.
  public static let crewMypageNicknameErrorDuplicated = L10n.tr("Localizable", "crew_mypage_nickname_error_duplicated", fallback: "이미 사용 중인 닉네임이에요.")
  /// 사용할 수 없는 닉네임이에요.
  public static let crewMypageNicknameErrorInvalid = L10n.tr("Localizable", "crew_mypage_nickname_error_invalid", fallback: "사용할 수 없는 닉네임이에요.")
  /// 예) 부지런한달팽이1024
  public static let crewMypageNicknameExample = L10n.tr("Localizable", "crew_mypage_nickname_example", fallback: "예) 부지런한달팽이1024")
  /// 닉네임
  public static let crewMypageNicknameLabel = L10n.tr("Localizable", "crew_mypage_nickname_label", fallback: "닉네임")
  /// 영문
  public static let crewMypageNicknameRuleEnglish = L10n.tr("Localizable", "crew_mypage_nickname_rule_english", fallback: "영문")
  /// 한글
  public static let crewMypageNicknameRuleHangul = L10n.tr("Localizable", "crew_mypage_nickname_rule_hangul", fallback: "한글")
  /// 숫자로 2~12자까지 입력할 수 있어요.
  public static let crewMypageNicknameRuleLength = L10n.tr("Localizable", "crew_mypage_nickname_rule_length", fallback: "숫자로 2~12자까지 입력할 수 있어요.")
  /// 저장
  public static let crewMypageNicknameSave = L10n.tr("Localizable", "crew_mypage_nickname_save", fallback: "저장")
  /// 닉네임을 변경했어요.
  public static let crewMypageNicknameSaved = L10n.tr("Localizable", "crew_mypage_nickname_saved", fallback: "닉네임을 변경했어요.")
  /// 닉네임 변경
  public static let crewMypageNicknameTitle = L10n.tr("Localizable", "crew_mypage_nickname_title", fallback: "닉네임 변경")
  /// 입력한 닉네임은 댓글
  public static let crewMypageNicknameUsageComment = L10n.tr("Localizable", "crew_mypage_nickname_usage_comment", fallback: "입력한 닉네임은 댓글")
  /// 크루원 목록에 표시돼요.
  public static let crewMypageNicknameUsageMember = L10n.tr("Localizable", "crew_mypage_nickname_usage_member", fallback: "크루원 목록에 표시돼요.")
  /// 리뷰
  public static let crewMypageNicknameUsageReview = L10n.tr("Localizable", "crew_mypage_nickname_usage_review", fallback: "리뷰")
  /// 운영 중 %@
  public static func crewMypageOperatingCount(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_mypage_operating_count", String(describing: p1), fallback: "운영 중 %@")
  }
  /// 포인트 내역
  public static let crewMypagePointHistory = L10n.tr("Localizable", "crew_mypage_point_history", fallback: "포인트 내역")
  /// 자동 공지
  public static let crewNoticeAuto = L10n.tr("Localizable", "crew_notice_auto", fallback: "자동 공지")
  /// 아직 공지가 없어요.
  public static let crewNoticeEmpty = L10n.tr("Localizable", "crew_notice_empty", fallback: "아직 공지가 없어요.")
  /// 참가를 확정한 크루원만 볼 수 있어요.
  public static let crewNoticeForbiddenDesc = L10n.tr("Localizable", "crew_notice_forbidden_desc", fallback: "참가를 확정한 크루원만 볼 수 있어요.")
  /// 공지를 볼 수 없어요
  public static let crewNoticeForbiddenTitle = L10n.tr("Localizable", "crew_notice_forbidden_title", fallback: "공지를 볼 수 없어요")
  /// 크루장 공지
  public static let crewNoticeTitle = L10n.tr("Localizable", "crew_notice_title", fallback: "크루장 공지")
  /// 공지를 등록했어요.
  public static let crewNoticeWriteDone = L10n.tr("Localizable", "crew_notice_write_done", fallback: "공지를 등록했어요.")
  /// 공지를 수정했어요.
  public static let crewNoticeWriteEditDone = L10n.tr("Localizable", "crew_notice_write_edit_done", fallback: "공지를 수정했어요.")
  /// 크루장 공지 수정
  public static let crewNoticeWriteEditTitle = L10n.tr("Localizable", "crew_notice_write_edit_title", fallback: "크루장 공지 수정")
  /// 준비사항 변경은 자동으로 공지돼요.
  public static let crewNoticeWriteGuide = L10n.tr("Localizable", "crew_notice_write_guide", fallback: "준비사항 변경은 자동으로 공지돼요.")
  /// 크루원들에게 알림이 가요.
  public static let crewNoticeWriteHelp = L10n.tr("Localizable", "crew_notice_write_help", fallback: "크루원들에게 알림이 가요.")
  /// 내용
  public static let crewNoticeWriteLabel = L10n.tr("Localizable", "crew_notice_write_label", fallback: "내용")
  /// 크루원에게 알릴 내용을 입력해주세요
  public static let crewNoticeWritePlaceholder = L10n.tr("Localizable", "crew_notice_write_placeholder", fallback: "크루원에게 알릴 내용을 입력해주세요")
  /// 크루장 공지 작성
  public static let crewNoticeWriteTitle = L10n.tr("Localizable", "crew_notice_write_title", fallback: "크루장 공지 작성")
  /// 받은 알림이 없어요.
  public static let crewNotificationEmpty = L10n.tr("Localizable", "crew_notification_empty", fallback: "받은 알림이 없어요.")
  /// 관심 매물
  public static let crewNotificationFilterInterest = L10n.tr("Localizable", "crew_notification_filter_interest", fallback: "관심 매물")
  /// 아래 내용에 전체 동의해요.
  public static let crewPayAgreeAll = L10n.tr("Localizable", "crew_pay_agree_all", fallback: "아래 내용에 전체 동의해요.")
  /// 개인정보 수집 및 이용 동의
  public static let crewPayAgreePrivacy = L10n.tr("Localizable", "crew_pay_agree_privacy", fallback: "개인정보 수집 및 이용 동의")
  /// 취소/환불 규정 동의
  public static let crewPayAgreeRefund = L10n.tr("Localizable", "crew_pay_agree_refund", fallback: "취소/환불 규정 동의")
  /// [필수]
  public static let crewPayAgreeRequired = L10n.tr("Localizable", "crew_pay_agree_required", fallback: "[필수]")
  /// 서비스 이용약관 동의
  public static let crewPayAgreeTerms = L10n.tr("Localizable", "crew_pay_agree_terms", fallback: "서비스 이용약관 동의")
  /// 개인정보 제3자 제공 동의
  public static let crewPayAgreeThirdParty = L10n.tr("Localizable", "crew_pay_agree_third_party", fallback: "개인정보 제3자 제공 동의")
  /// 포인트로 전액 결제해요.
  /// 결제창 없이 바로 참가가 확정돼요.
  public static let crewPayAllPointGuide = L10n.tr("Localizable", "crew_pay_all_point_guide", fallback: "포인트로 전액 결제해요.\n결제창 없이 바로 참가가 확정돼요.")
  /// 결제 금액
  public static let crewPayAmount = L10n.tr("Localizable", "crew_pay_amount", fallback: "결제 금액")
  /// 참가 확정하기
  public static let crewPayConfirmButton = L10n.tr("Localizable", "crew_pay_confirm_button", fallback: "참가 확정하기")
  /// 신청한 크루가 취소되어
  /// 신청도 함께 취소됐어요.
  public static let crewPayFailCancelledDesc = L10n.tr("Localizable", "crew_pay_fail_cancelled_desc", fallback: "신청한 크루가 취소되어\n신청도 함께 취소됐어요.")
  /// 크루가 취소됐어요
  public static let crewPayFailCancelledTitle = L10n.tr("Localizable", "crew_pay_fail_cancelled_title", fallback: "크루가 취소됐어요")
  /// 다시 결제해주세요.
  public static let crewPayFailDesc = L10n.tr("Localizable", "crew_pay_fail_desc", fallback: "다시 결제해주세요.")
  /// 결제 시간이 지났어요
  public static let crewPayFailExpiredTitle = L10n.tr("Localizable", "crew_pay_fail_expired_title", fallback: "결제 시간이 지났어요")
  /// 보유 포인트와 사용 단위를 다시 확인해주세요.
  public static let crewPayFailPointDesc = L10n.tr("Localizable", "crew_pay_fail_point_desc", fallback: "보유 포인트와 사용 단위를 다시 확인해주세요.")
  /// 포인트를 쓸 수 없어요
  public static let crewPayFailPointTitle = L10n.tr("Localizable", "crew_pay_fail_point_title", fallback: "포인트를 쓸 수 없어요")
  /// 결제를 실패했어요
  public static let crewPayFailTitle = L10n.tr("Localizable", "crew_pay_fail_title", fallback: "결제를 실패했어요")
  /// 임장일 %@
  public static func crewPayMeetingDate(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_pay_meeting_date", String(describing: p1), fallback: "임장일 %@")
  }
  /// 결제수단은 결제하기를
  /// 누른 뒤 결제창에서 골라요.
  public static let crewPayMethodGuide = L10n.tr("Localizable", "crew_pay_method_guide", fallback: "결제수단은 결제하기를\n누른 뒤 결제창에서 골라요.")
  /// 포인트
  public static let crewPayPoint = L10n.tr("Localizable", "crew_pay_point", fallback: "포인트")
  /// 보유 %@
  public static func crewPayPointBalance(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_pay_point_balance", String(describing: p1), fallback: "보유 %@")
  }
  /// 1P를 1원으로
  public static let crewPayPointGuideRate = L10n.tr("Localizable", "crew_pay_point_guide_rate", fallback: "1P를 1원으로")
  /// 100P 단위로 쓸 수 있어요.
  public static let crewPayPointGuideUnit = L10n.tr("Localizable", "crew_pay_point_guide_unit", fallback: "100P 단위로 쓸 수 있어요.")
  /// 전액 사용
  public static let crewPayPointUseAll = L10n.tr("Localizable", "crew_pay_point_use_all", fallback: "전액 사용")
  /// 포인트 사용
  public static let crewPayPointUsed = L10n.tr("Localizable", "crew_pay_point_used", fallback: "포인트 사용")
  /// 다시 결제
  public static let crewPayRetry = L10n.tr("Localizable", "crew_pay_retry", fallback: "다시 결제")
  /// %@로 결제할게요
  public static func crewPayTitlePoint(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_pay_title_point", String(describing: p1), fallback: "%@로 결제할게요")
  }
  /// %@을 결제할게요
  public static func crewPayTitleWon(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_pay_title_won", String(describing: p1), fallback: "%@을 결제할게요")
  }
  /// 지금은 앱에서 결제할 수 없어요.
  /// 잠시 후 다시 시도해주세요.
  public static let crewPayUnsupportedDesc = L10n.tr("Localizable", "crew_pay_unsupported_desc", fallback: "지금은 앱에서 결제할 수 없어요.\n잠시 후 다시 시도해주세요.")
  /// 결제 준비 중이에요
  public static let crewPayUnsupportedTitle = L10n.tr("Localizable", "crew_pay_unsupported_title", fallback: "결제 준비 중이에요")
  /// 파일을 열 수 없어요.
  public static let crewPdfLoadFailed = L10n.tr("Localizable", "crew_pdf_load_failed", fallback: "파일을 열 수 없어요.")
  /// 보유 포인트
  public static let crewPointBalance = L10n.tr("Localizable", "crew_point_balance", fallback: "보유 포인트")
  /// 포인트 내역이 없어요.
  public static let crewPointEmpty = L10n.tr("Localizable", "crew_point_empty", fallback: "포인트 내역이 없어요.")
  /// %@ 소멸
  public static func crewPointExpireDate(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_point_expire_date", String(describing: p1), fallback: "%@ 소멸")
  }
  /// %@가 %@에 소멸돼요.
  public static func crewPointExpiringSoon(_ p1: Any, _ p2: Any) -> String {
    return L10n.tr("Localizable", "crew_point_expiring_soon", String(describing: p1), String(describing: p2), fallback: "%@가 %@에 소멸돼요.")
  }
  /// 적립
  public static let crewPointFilterEarn = L10n.tr("Localizable", "crew_point_filter_earn", fallback: "적립")
  /// 소멸
  public static let crewPointFilterExpire = L10n.tr("Localizable", "crew_point_filter_expire", fallback: "소멸")
  /// 사용
  public static let crewPointFilterUse = L10n.tr("Localizable", "crew_point_filter_use", fallback: "사용")
  /// 소멸 30일 전에 알림을 보내드려요.
  public static let crewPointGuideAlert = L10n.tr("Localizable", "crew_point_guide_alert", fallback: "소멸 30일 전에 알림을 보내드려요.")
  /// 결제 때 1P를 1원으로 써요.
  public static let crewPointGuideRate = L10n.tr("Localizable", "crew_point_guide_rate", fallback: "결제 때 1P를 1원으로 써요.")
  /// 받은 날부터 1년 동안 쓸 수 있어요.
  public static let crewPointGuideValidity = L10n.tr("Localizable", "crew_point_guide_validity", fallback: "받은 날부터 1년 동안 쓸 수 있어요.")
  /// 모집 글을 수정했어요.
  public static let crewPostEditDone = L10n.tr("Localizable", "crew_post_edit_done", fallback: "모집 글을 수정했어요.")
  /// 모집 시작 전이라 모든 항목을 수정할 수 있어요.
  public static let crewPostEditGuideAll = L10n.tr("Localizable", "crew_post_edit_guide_all", fallback: "모집 시작 전이라 모든 항목을 수정할 수 있어요.")
  /// 임장 전날 0시부터는 수정할 수 없어요.
  public static let crewPostEditGuideLock = L10n.tr("Localizable", "crew_post_edit_guide_lock", fallback: "임장 전날 0시부터는 수정할 수 없어요.")
  /// 저장하면 크루원에게 알림이 가고
  public static let crewPostEditGuideNotify = L10n.tr("Localizable", "crew_post_edit_guide_notify", fallback: "저장하면 크루원에게 알림이 가고")
  /// 준비사항만 수정할 수 있어요.
  public static let crewPostEditGuideScope = L10n.tr("Localizable", "crew_post_edit_guide_scope", fallback: "준비사항만 수정할 수 있어요.")
  /// 이 물건 임장크루 %@
  public static func crewPropertyCrewTitle(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_property_crew_title", String(describing: p1), fallback: "이 물건 임장크루 %@")
  }
  /// %@ 등록
  public static func crewPropertyReportDate(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_property_report_date", String(describing: p1), fallback: "%@ 등록")
  }
  /// 좋아요 %@
  public static func crewPropertyReportLike(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_property_report_like", String(describing: p1), fallback: "좋아요 %@")
  }
  /// 이 물건 크루장 보고서 %@
  public static func crewPropertyReportTitle(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_property_report_title", String(describing: p1), fallback: "이 물건 크루장 보고서 %@")
  }
  /// %@ 구매
  public static func crewPurchaseDate(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_purchase_date", String(describing: p1), fallback: "%@ 구매")
  }
  /// 구매한 보고서가 없어요.
  public static let crewPurchaseEmpty = L10n.tr("Localizable", "crew_purchase_empty", fallback: "구매한 보고서가 없어요.")
  /// 정가
  public static let crewPurchasePriceList = L10n.tr("Localizable", "crew_purchase_price_list", fallback: "정가")
  /// 크루원 할인가
  public static let crewPurchasePriceMember = L10n.tr("Localizable", "crew_purchase_price_member", fallback: "크루원 할인가")
  /// %@이 환불됐어요.
  public static func crewRefundAmountDone(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_refund_amount_done", String(describing: p1), fallback: "%@이 환불됐어요.")
  }
  /// %@에
  public static func crewRefundOnDate(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_refund_on_date", String(describing: p1), fallback: "%@에")
  }
  /// %@가 환불됐어요.
  public static func crewRefundPointDone(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_refund_point_done", String(describing: p1), fallback: "%@가 환불됐어요.")
  }
  /// 포인트로 전액 결제해요.
  /// 결제창 없이 바로 구매가 완료돼요.
  public static let crewReportPayAllPointGuide = L10n.tr("Localizable", "crew_report_pay_all_point_guide", fallback: "포인트로 전액 결제해요.\n결제창 없이 바로 구매가 완료돼요.")
  /// %@ 임장을 완료했어요.
  public static func crewReportRegisterCompleted(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_report_register_completed", String(describing: p1), fallback: "%@ 임장을 완료했어요.")
  }
  /// 크루장 보고서를 등록했어요.
  public static let crewReportRegisterDone = L10n.tr("Localizable", "crew_report_register_done", fallback: "크루장 보고서를 등록했어요.")
  /// 이 대상의 크루장 보고서는 이미 등록했어요.
  public static let crewReportRegisterErrorExists = L10n.tr("Localizable", "crew_report_register_error_exists", fallback: "이 대상의 크루장 보고서는 이미 등록했어요.")
  /// 이미 등록한 보고서가 있어요
  public static let crewReportRegisterErrorExistsTitle = L10n.tr("Localizable", "crew_report_register_error_exists_title", fallback: "이미 등록한 보고서가 있어요")
  /// PDF 파일만 올릴 수 있어요.
  public static let crewReportRegisterErrorPdf = L10n.tr("Localizable", "crew_report_register_error_pdf", fallback: "PDF 파일만 올릴 수 있어요.")
  /// 보고서 대상을 다시 골라주세요.
  public static let crewReportRegisterErrorTarget = L10n.tr("Localizable", "crew_report_register_error_target", fallback: "보고서 대상을 다시 골라주세요.")
  /// 파일
  public static let crewReportRegisterFile = L10n.tr("Localizable", "crew_report_register_file", fallback: "파일")
  /// PDF 파일을 선택해주세요
  public static let crewReportRegisterFilePlaceholder = L10n.tr("Localizable", "crew_report_register_file_placeholder", fallback: "PDF 파일을 선택해주세요")
  /// 소개는 구매 전에도 누구나 볼 수 있어요.
  public static let crewReportRegisterIntroHelp = L10n.tr("Localizable", "crew_report_register_intro_help", fallback: "소개는 구매 전에도 누구나 볼 수 있어요.")
  /// 구매 전에 보여줄 소개를 입력해주세요
  public static let crewReportRegisterIntroPlaceholder = L10n.tr("Localizable", "crew_report_register_intro_placeholder", fallback: "구매 전에 보여줄 소개를 입력해주세요")
  /// 크루장 보고서 등록
  public static let crewReportRegisterNav = L10n.tr("Localizable", "crew_report_register_nav", fallback: "크루장 보고서 등록")
  /// 판매 가격
  public static let crewReportRegisterPrice = L10n.tr("Localizable", "crew_report_register_price", fallback: "판매 가격")
  /// 크루장 정산
  public static let crewReportRegisterSettlement = L10n.tr("Localizable", "crew_report_register_settlement", fallback: "크루장 정산")
  /// 판매 금액의 90%%
  public static let crewReportRegisterSettlementRate = L10n.tr("Localizable", "crew_report_register_settlement_rate", fallback: "판매 금액의 90%%")
  /// 등록하기
  public static let crewReportRegisterSubmit = L10n.tr("Localizable", "crew_report_register_submit", fallback: "등록하기")
  /// 보고서 대상
  public static let crewReportRegisterTarget = L10n.tr("Localizable", "crew_report_register_target", fallback: "보고서 대상")
  /// 제목을 입력해주세요
  public static let crewReportRegisterTitlePlaceholder = L10n.tr("Localizable", "crew_report_register_title_placeholder", fallback: "제목을 입력해주세요")
  /// 제출하기
  public static let crewReportSubmitButton = L10n.tr("Localizable", "crew_report_submit_button", fallback: "제출하기")
  /// 보고서를 제출했어요.
  public static let crewReportSubmitDone = L10n.tr("Localizable", "crew_report_submit_done", fallback: "보고서를 제출했어요.")
  /// 이 대상의 보고서는 이미 제출했어요.
  public static let crewReportSubmitErrorExists = L10n.tr("Localizable", "crew_report_submit_error_exists", fallback: "이 대상의 보고서는 이미 제출했어요.")
  /// 이미 제출한 보고서가 있어요
  public static let crewReportSubmitErrorExistsTitle = L10n.tr("Localizable", "crew_report_submit_error_exists_title", fallback: "이미 제출한 보고서가 있어요")
  /// 보고서 제출
  public static let crewReportSubmitNav = L10n.tr("Localizable", "crew_report_submit_nav", fallback: "보고서 제출")
  /// 적립은 크루당 1회예요.
  public static let crewReportSubmitRewardOnce = L10n.tr("Localizable", "crew_report_submit_reward_once", fallback: "적립은 크루당 1회예요.")
  /// 공개 범위
  public static let crewReportSubmitVisibility = L10n.tr("Localizable", "crew_report_submit_visibility", fallback: "공개 범위")
  /// 기본 설정은 크루원만이에요.
  public static let crewReportSubmitVisibilityHelp = L10n.tr("Localizable", "crew_report_submit_visibility_help", fallback: "기본 설정은 크루원만이에요.")
  /// 내 보고서를 제출하면 볼 수 있어요.
  public static let crewReportViewerLockedDesc = L10n.tr("Localizable", "crew_report_viewer_locked_desc", fallback: "내 보고서를 제출하면 볼 수 있어요.")
  /// 크루원만 공개한 보고서예요
  public static let crewReportViewerLockedTitle = L10n.tr("Localizable", "crew_report_viewer_locked_title", fallback: "크루원만 공개한 보고서예요")
  /// 미리보기는 앞 %@쪽까지예요.
  public static func crewReportViewerPreviewLimit(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_report_viewer_preview_limit", String(describing: p1), fallback: "미리보기는 앞 %@쪽까지예요.")
  }
  /// %@에 구매하기
  public static func crewReportViewerPurchase(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_report_viewer_purchase", String(describing: p1), fallback: "%@에 구매하기")
  }
  /// 크루원만
  public static let crewReportViewerVisibilityCrewOnly = L10n.tr("Localizable", "crew_report_viewer_visibility_crew_only", fallback: "크루원만")
  /// 전체 공개
  public static let crewReportViewerVisibilityPublic = L10n.tr("Localizable", "crew_report_viewer_visibility_public", fallback: "전체 공개")
  /// 크루원만
  public static let crewReportVisibilityCrew = L10n.tr("Localizable", "crew_report_visibility_crew", fallback: "크루원만")
  /// 전체 공개
  public static let crewReportVisibilityPublic = L10n.tr("Localizable", "crew_report_visibility_public", fallback: "전체 공개")
  /// 리뷰를 등록했어요.
  public static let crewReviewFormDone = L10n.tr("Localizable", "crew_review_form_done", fallback: "리뷰를 등록했어요.")
  /// 신고로 숨겨진 리뷰는 고칠 수 없어요.
  public static let crewReviewFormHiddenDesc = L10n.tr("Localizable", "crew_review_form_hidden_desc", fallback: "신고로 숨겨진 리뷰는 고칠 수 없어요.")
  /// 리뷰를 수정할 수 없어요
  public static let crewReviewFormHiddenTitle = L10n.tr("Localizable", "crew_review_form_hidden_title", fallback: "리뷰를 수정할 수 없어요")
  /// 리뷰
  public static let crewReviewFormLabelContent = L10n.tr("Localizable", "crew_review_form_label_content", fallback: "리뷰")
  /// 공개 범위
  public static let crewReviewFormLabelVisibility = L10n.tr("Localizable", "crew_review_form_label_visibility", fallback: "공개 범위")
  /// 분석 내용 등
  public static let crewReviewFormPlaceholderAnalysis = L10n.tr("Localizable", "crew_review_form_placeholder_analysis", fallback: "분석 내용 등")
  /// 임장 리뷰를 남겨주세요
  public static let crewReviewFormPlaceholderGuide = L10n.tr("Localizable", "crew_review_form_placeholder_guide", fallback: "임장 리뷰를 남겨주세요")
  /// 진행 방식
  public static let crewReviewFormPlaceholderMethod = L10n.tr("Localizable", "crew_review_form_placeholder_method", fallback: "진행 방식")
  /// 임장은 어땠나요?
  public static let crewReviewFormQuestion = L10n.tr("Localizable", "crew_review_form_question", fallback: "임장은 어땠나요?")
  /// 저장
  public static let crewReviewFormSave = L10n.tr("Localizable", "crew_review_form_save", fallback: "저장")
  /// 리뷰를 수정했어요.
  public static let crewReviewFormSaved = L10n.tr("Localizable", "crew_review_form_saved", fallback: "리뷰를 수정했어요.")
  /// 등록하기
  public static let crewReviewFormSubmit = L10n.tr("Localizable", "crew_review_form_submit", fallback: "등록하기")
  /// 임장 리뷰
  public static let crewReviewFormTitle = L10n.tr("Localizable", "crew_review_form_title", fallback: "임장 리뷰")
  /// 나만 보기
  public static let crewReviewFormVisibilityPrivate = L10n.tr("Localizable", "crew_review_form_visibility_private", fallback: "나만 보기")
  /// 공개
  public static let crewReviewFormVisibilityPublic = L10n.tr("Localizable", "crew_review_form_visibility_public", fallback: "공개")
  /// 지역명이나 크루장 이름으로 검색해보세요.
  public static let crewSearchEmptyDesc = L10n.tr("Localizable", "crew_search_empty_desc", fallback: "지역명이나 크루장 이름으로 검색해보세요.")
  /// 검색 결과가 없어요.
  public static let crewSearchEmptyTitle = L10n.tr("Localizable", "crew_search_empty_title", fallback: "검색 결과가 없어요.")
  /// 크루
  public static let crewSearchGroupCrew = L10n.tr("Localizable", "crew_search_group_crew", fallback: "크루")
  /// 크루장
  public static let crewSearchGroupLeader = L10n.tr("Localizable", "crew_search_group_leader", fallback: "크루장")
  /// 크루명
  public static let crewSearchPlaceholderCrew = L10n.tr("Localizable", "crew_search_placeholder_crew", fallback: "크루명")
  /// 크루장 검색
  public static let crewSearchPlaceholderLeader = L10n.tr("Localizable", "crew_search_placeholder_leader", fallback: "크루장 검색")
  /// 검색결과
  public static let crewSearchResult = L10n.tr("Localizable", "crew_search_result", fallback: "검색결과")
  /// 모집예정 크루도 보기
  public static let crewSearchShowUpcoming = L10n.tr("Localizable", "crew_search_show_upcoming", fallback: "모집예정 크루도 보기")
  /// 정확도순
  public static let crewSearchSortRelevance = L10n.tr("Localizable", "crew_search_sort_relevance", fallback: "정확도순")
  /// 정산 예정일
  public static let crewSettlementDate = L10n.tr("Localizable", "crew_settlement_date", fallback: "정산 예정일")
  /// 이 달에 정산할 내역이 없어요.
  public static let crewSettlementEmpty = L10n.tr("Localizable", "crew_settlement_empty", fallback: "이 달에 정산할 내역이 없어요.")
  /// 정산 예정
  public static let crewSettlementExpected = L10n.tr("Localizable", "crew_settlement_expected", fallback: "정산 예정")
  /// 수수료 %@
  public static func crewSettlementFee(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_settlement_fee", String(describing: p1), fallback: "수수료 %@")
  }
  /// 건별 내역 %@
  public static func crewSettlementItems(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_settlement_items", String(describing: p1), fallback: "건별 내역 %@")
  }
  /// %@년 %@월
  public static func crewSettlementMonth(_ p1: Any, _ p2: Any) -> String {
    return L10n.tr("Localizable", "crew_settlement_month", String(describing: p1), String(describing: p2), fallback: "%@년 %@월")
  }
  /// 결제 %@
  public static func crewSettlementPaid(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_settlement_paid", String(describing: p1), fallback: "결제 %@")
  }
  /// 크루원이 포인트로 낸 금액도 정산해 드려요.
  public static let crewSettlementPointInfo = L10n.tr("Localizable", "crew_settlement_point_info", fallback: "크루원이 포인트로 낸 금액도 정산해 드려요.")
  /// 보고서 판매
  public static let crewSettlementReportSales = L10n.tr("Localizable", "crew_settlement_report_sales", fallback: "보고서 판매")
  /// 안내 사항을 모두 확인했어요.
  public static let crewSignoutCheck = L10n.tr("Localizable", "crew_signout_check", fallback: "안내 사항을 모두 확인했어요.")
  /// 참여 중이거나 운영 중인 크루가 있으면
  /// 탈퇴할 수 없어요.
  public static let crewSignoutInProgress = L10n.tr("Localizable", "crew_signout_in_progress", fallback: "참여 중이거나 운영 중인 크루가 있으면\n탈퇴할 수 없어요.")
  /// 모집중 또는 성사 상태인
  /// 크루가 %@건 있어요.
  public static func crewSignoutLeaderMessage(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_signout_leader_message", String(describing: p1), fallback: "모집중 또는 성사 상태인\n크루가 %@건 있어요.")
  }
  /// 운영 중인 크루가 있어요
  public static let crewSignoutLeaderTitle = L10n.tr("Localizable", "crew_signout_leader_title", fallback: "운영 중인 크루가 있어요")
  /// 내 크루 보기
  public static let crewSignoutMemberAction = L10n.tr("Localizable", "crew_signout_member_action", fallback: "내 크루 보기")
  /// 참가 확정 또는 결제 대기 상태인
  /// 크루가 %@건 있어요.
  public static func crewSignoutMemberMessage(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_signout_member_message", String(describing: p1), fallback: "참가 확정 또는 결제 대기 상태인\n크루가 %@건 있어요.")
  }
  /// 참여 중인 크루가 있어요
  public static let crewSignoutMemberTitle = L10n.tr("Localizable", "crew_signout_member_title", fallback: "참여 중인 크루가 있어요")
  /// 개인정보는 개인정보 처리방침에 따라 삭제돼요.
  public static let crewSignoutPrivacy = L10n.tr("Localizable", "crew_signout_privacy", fallback: "개인정보는 개인정보 처리방침에 따라 삭제돼요.")
  /// 탈퇴 전 확인해주세요
  public static let crewSignoutTitle = L10n.tr("Localizable", "crew_signout_title", fallback: "탈퇴 전 확인해주세요")
  /// 내가 취소
  public static let crewStatusCancelledByMe = L10n.tr("Localizable", "crew_status_cancelled_by_me", fallback: "내가 취소")
  /// 참가 확정
  public static let crewStatusConfirmed = L10n.tr("Localizable", "crew_status_confirmed", fallback: "참가 확정")
  /// 작성 중
  public static let crewStatusDraft = L10n.tr("Localizable", "crew_status_draft", fallback: "작성 중")
  /// 결제 만료
  public static let crewStatusPaymentExpired = L10n.tr("Localizable", "crew_status_payment_expired", fallback: "결제 만료")
  /// 결제 대기
  public static let crewStatusPendingPayment = L10n.tr("Localizable", "crew_status_pending_payment", fallback: "결제 대기")
  /// 모집 마감
  public static let crewStatusRecruitClosed = L10n.tr("Localizable", "crew_status_recruit_closed", fallback: "모집 마감")
  /// 자동 입력 항목
  public static let crewTemplateAutoFill = L10n.tr("Localizable", "crew_template_auto_fill", fallback: "자동 입력 항목")
  /// 복제
  public static let crewTemplateCopy = L10n.tr("Localizable", "crew_template_copy", fallback: "복제")
  /// 삭제
  public static let crewTemplateDelete = L10n.tr("Localizable", "crew_template_delete", fallback: "삭제")
  /// 삭제한 템플릿은 되돌릴 수 없어요.
  public static let crewTemplateDeleteDesc = L10n.tr("Localizable", "crew_template_delete_desc", fallback: "삭제한 템플릿은 되돌릴 수 없어요.")
  /// 템플릿을 삭제할까요?
  public static let crewTemplateDeleteTitle = L10n.tr("Localizable", "crew_template_delete_title", fallback: "템플릿을 삭제할까요?")
  /// 수정
  public static let crewTemplateEdit = L10n.tr("Localizable", "crew_template_edit", fallback: "수정")
  /// 템플릿 편집
  public static let crewTemplateEditTitle = L10n.tr("Localizable", "crew_template_edit_title", fallback: "템플릿 편집")
  /// 모집 글을 쓸 때 불러와 쓸 수 있고
  public static let crewTemplateGuideLoad = L10n.tr("Localizable", "crew_template_guide_load", fallback: "모집 글을 쓸 때 불러와 쓸 수 있고")
  /// 최대 %@개까지 저장돼요.
  public static func crewTemplateGuideMax(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_template_guide_max", String(describing: p1), fallback: "최대 %@개까지 저장돼요.")
  }
  /// 템플릿은 최대 %@개까지 저장할 수 있어요.
  public static func crewTemplateLimit(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_template_limit", String(describing: p1), fallback: "템플릿은 최대 %@개까지 저장할 수 있어요.")
  }
  /// 대표 템플릿으로 설정
  public static let crewTemplateMakeRepresentative = L10n.tr("Localizable", "crew_template_make_representative", fallback: "대표 템플릿으로 설정")
  /// 템플릿 이름
  public static let crewTemplateName = L10n.tr("Localizable", "crew_template_name", fallback: "템플릿 이름")
  /// 예) 기본 소개
  public static let crewTemplateNamePlaceholder = L10n.tr("Localizable", "crew_template_name_placeholder", fallback: "예) 기본 소개")
  /// 새 템플릿 만들기
  public static let crewTemplateNew = L10n.tr("Localizable", "crew_template_new", fallback: "새 템플릿 만들기")
  /// 미리보기
  public static let crewTemplatePreview = L10n.tr("Localizable", "crew_template_preview", fallback: "미리보기")
  /// 대표
  public static let crewTemplateRepresentative = L10n.tr("Localizable", "crew_template_representative", fallback: "대표")
  /// 대표 템플릿은 크루장 프로필 소개에 노출돼요.
  public static let crewTemplateRepresentativeHelp = L10n.tr("Localizable", "crew_template_representative_help", fallback: "대표 템플릿은 크루장 프로필 소개에 노출돼요.")
  /// 대표 템플릿은 삭제할 수 없어요.
  public static let crewTemplateRepresentativeRequired = L10n.tr("Localizable", "crew_template_representative_required", fallback: "대표 템플릿은 삭제할 수 없어요.")
  /// 템플릿을 저장했어요.
  public static let crewTemplateSaved = L10n.tr("Localizable", "crew_template_saved", fallback: "템플릿을 저장했어요.")
  /// 대표로 설정
  public static let crewTemplateSetRepresentative = L10n.tr("Localizable", "crew_template_set_representative", fallback: "대표로 설정")
  /// %@ 수정
  public static func crewTemplateUpdated(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_template_updated", String(describing: p1), fallback: "%@ 수정")
  }
  /// 크루 %@개에 사용
  public static func crewTemplateUsed(_ p1: Any) -> String {
    return L10n.tr("Localizable", "crew_template_used", String(describing: p1), fallback: "크루 %@개에 사용")
  }
  /// 문제가 발생했습니다.
  /// [error code: %@]
  public static func errorDefault(_ p1: Any) -> String {
    return L10n.tr("Localizable", "error_default", String(describing: p1), fallback: "문제가 발생했습니다.\n[error code: %@]")
  }
  /// 유효하지 않은 범위
  public static let errorInvalidStatusCode = L10n.tr("Localizable", "error_invalid_status_code", fallback: "유효하지 않은 범위")
  /// 로그인 되었습니다!
  public static let errorLoginSuccess = L10n.tr("Localizable", "error_login_success", fallback: "로그인 되었습니다!")
  /// 메일을 보낼 수 있는 앱이 없습니다.
  public static let errorNoMailApp = L10n.tr("Localizable", "error_no_mail_app", fallback: "메일을 보낼 수 있는 앱이 없습니다.")
  /// 에러
  public static let errorTitle = L10n.tr("Localizable", "error_title", fallback: "에러")
  /// 엑세스토큰 인증 실패
  public static let errorUnauthorized = L10n.tr("Localizable", "error_unauthorized", fallback: "엑세스토큰 인증 실패")
  /// 알 수 없는 오류
  public static let errorUnknown = L10n.tr("Localizable", "error_unknown", fallback: "알 수 없는 오류")
  /// 전체
  public static let homeDefaultArea = L10n.tr("Localizable", "home_default_area", fallback: "전체")
  /// 관심 내역이 없어요.
  public static let interestViewNone = L10n.tr("Localizable", "interest_view_none", fallback: "관심 내역이 없어요.")
  /// 아파트
  public static let itemTypeApartment = L10n.tr("Localizable", "item_type_apartment", fallback: "아파트")
  /// 문의하실 내용을 입력해주세요.
  public static let mypageChatBody = L10n.tr("Localizable", "mypage_chat_body", fallback: "문의하실 내용을 입력해주세요.")
  /// [민달팽이] 문의 메일
  public static let mypageChatTitle = L10n.tr("Localizable", "mypage_chat_title", fallback: "[민달팽이] 문의 메일")
  /// 애플로 로그인
  public static let mypageLoginApple = L10n.tr("Localizable", "mypage_login_apple", fallback: "애플로 로그인")
  /// 구글로 로그인
  public static let mypageLoginGoogle = L10n.tr("Localizable", "mypage_login_google", fallback: "구글로 로그인")
  /// 카카오로 로그인
  public static let mypageLoginKakao = L10n.tr("Localizable", "mypage_login_kakao", fallback: "카카오로 로그인")
  /// 네이버로 로그인
  public static let mypageLoginNaver = L10n.tr("Localizable", "mypage_login_naver", fallback: "네이버로 로그인")
  /// 애플
  public static let mypageProviderApple = L10n.tr("Localizable", "mypage_provider_apple", fallback: "애플")
  /// 구글
  public static let mypageProviderGoogle = L10n.tr("Localizable", "mypage_provider_google", fallback: "구글")
  /// 카카오
  public static let mypageProviderKakao = L10n.tr("Localizable", "mypage_provider_kakao", fallback: "카카오")
  /// 네이버
  public static let mypageProviderNaver = L10n.tr("Localizable", "mypage_provider_naver", fallback: "네이버")
  /// slugdeveloper@gmail.com
  public static let mypageSlugEmailAddress = L10n.tr("Localizable", "mypage_slug_email_address", fallback: "slugdeveloper@gmail.com")
  /// 인터넷 상태를 확인해주세요
  public static let networkDisconnectedCheck = L10n.tr("Localizable", "network_disconnected_check", fallback: "인터넷 상태를 확인해주세요")
  /// 인터넷 연결이 되면 바로 사용할 수 있어요
  public static let networkDisconnectedDescription = L10n.tr("Localizable", "network_disconnected_description", fallback: "인터넷 연결이 되면 바로 사용할 수 있어요")
  /// 인터넷 연결이 되지 않아요
  public static let networkDisconnectedTitle = L10n.tr("Localizable", "network_disconnected_title", fallback: "인터넷 연결이 되지 않아요")
  /// 구글로 로그인
  public static let onboardLoginGoogle = L10n.tr("Localizable", "onboard_login_google", fallback: "구글로 로그인")
  /// 카카오로 로그인
  public static let onboardLoginKakao = L10n.tr("Localizable", "onboard_login_kakao", fallback: "카카오로 로그인")
  /// 네이버로 로그인
  public static let onboardLoginNaver = L10n.tr("Localizable", "onboard_login_naver", fallback: "네이버로 로그인")
  /// 휴대폰 설정 > 앱 > 민들팽이
  public static let onboardPermissionChangePath = L10n.tr("Localizable", "onboard_permission_change_path", fallback: "휴대폰 설정 > 앱 > 민들팽이")
  /// 접근 권한 변경 안내
  public static let onboardPermissionChangeTitle = L10n.tr("Localizable", "onboard_permission_change_title", fallback: "접근 권한 변경 안내")
  /// 접근 권한은 서비스 사용 중 필요한 시점에 동의를 받고 있습니다. 허용하지 않을 경우에도 해당 기능 외 서비스는 이용할 수 있습니다.
  public static let onboardPermissionGuideDesc = L10n.tr("Localizable", "onboard_permission_guide_desc", fallback: "접근 권한은 서비스 사용 중 필요한 시점에 동의를 받고 있습니다. 허용하지 않을 경우에도 해당 기능 외 서비스는 이용할 수 있습니다.")
  /// 접근 권한 안내
  public static let onboardPermissionGuideTitle = L10n.tr("Localizable", "onboard_permission_guide_title", fallback: "접근 권한 안내")
  /// 위치
  public static let onboardPermissionLocation = L10n.tr("Localizable", "onboard_permission_location", fallback: "위치")
  /// 위치 및 부동산 찾기
  public static let onboardPermissionLocationDesc = L10n.tr("Localizable", "onboard_permission_location_desc", fallback: "위치 및 부동산 찾기")
  /// 알림
  public static let onboardPermissionNotification = L10n.tr("Localizable", "onboard_permission_notification", fallback: "알림")
  /// 알림 및 메시지 전송
  public static let onboardPermissionNotificationDesc = L10n.tr("Localizable", "onboard_permission_notification_desc", fallback: "알림 및 메시지 전송")
  /// 선택 권한
  public static let onboardPermissionOptional = L10n.tr("Localizable", "onboard_permission_optional", fallback: "선택 권한")
  /// 앱 사용을 위해
  /// 접근 권한을 허용해주세요.
  public static let onboardPermissionTitle = L10n.tr("Localizable", "onboard_permission_title", fallback: "앱 사용을 위해\n접근 권한을 허용해주세요.")
  /// 아파트
  public static let propertyTypeApartment = L10n.tr("Localizable", "property_type_apartment", fallback: "아파트")
  /// 건물
  public static let propertyTypeBuilding = L10n.tr("Localizable", "property_type_building", fallback: "건물")
  /// 주택
  public static let propertyTypeHousing = L10n.tr("Localizable", "property_type_housing", fallback: "주택")
  /// 토지
  public static let propertyTypeLand = L10n.tr("Localizable", "property_type_land", fallback: "토지")
  /// 오피스텔
  public static let propertyTypeOfficetel = L10n.tr("Localizable", "property_type_officetel", fallback: "오피스텔")
  /// 기타
  public static let propertyTypeOther = L10n.tr("Localizable", "property_type_other", fallback: "기타")
  /// 상점
  public static let propertyTypeShop = L10n.tr("Localizable", "property_type_shop", fallback: "상점")
  /// 빌라
  public static let propertyTypeVilla = L10n.tr("Localizable", "property_type_villa", fallback: "빌라")
  /// 세부 주소 입력
  public static let reportCrewCreateAddressPlaceholder = L10n.tr("Localizable", "report_crew_create_address_placeholder", fallback: "세부 주소 입력")
  /// 상권분석
  public static let reportCrewCreateAnalysisCommercial = L10n.tr("Localizable", "report_crew_create_analysis_commercial", fallback: "상권분석")
  /// 주변인프라
  public static let reportCrewCreateAnalysisInfra = L10n.tr("Localizable", "report_crew_create_analysis_infra", fallback: "주변인프라")
  /// 분석할 내용 (중복선택 가능)
  public static let reportCrewCreateAnalysisLabel = L10n.tr("Localizable", "report_crew_create_analysis_label", fallback: "분석할 내용 (중복선택 가능)")
  /// 내용을 작성해주세요
  public static let reportCrewCreateAnalysisPlaceholder = L10n.tr("Localizable", "report_crew_create_analysis_placeholder", fallback: "내용을 작성해주세요")
  /// 시세
  public static let reportCrewCreateAnalysisPrice = L10n.tr("Localizable", "report_crew_create_analysis_price", fallback: "시세")
  /// 학군
  public static let reportCrewCreateAnalysisSchool = L10n.tr("Localizable", "report_crew_create_analysis_school", fallback: "학군")
  /// 임장날짜
  public static let reportCrewCreateDateLabel = L10n.tr("Localizable", "report_crew_create_date_label", fallback: "임장날짜")
  /// 날짜를 선택해주세요
  public static let reportCrewCreateDatePlaceholder = L10n.tr("Localizable", "report_crew_create_date_placeholder", fallback: "날짜를 선택해주세요")
  /// 참가비
  public static let reportCrewCreateFeeLabel = L10n.tr("Localizable", "report_crew_create_fee_label", fallback: "참가비")
  /// 참가비를 입력해주세요
  public static let reportCrewCreateFeePlaceholder = L10n.tr("Localizable", "report_crew_create_fee_placeholder", fallback: "참가비를 입력해주세요")
  /// 임장크루 소개
  public static let reportCrewCreateIntroLabel = L10n.tr("Localizable", "report_crew_create_intro_label", fallback: "임장크루 소개")
  /// 모집인원
  public static let reportCrewCreateMembersLabel = L10n.tr("Localizable", "report_crew_create_members_label", fallback: "모집인원")
  /// 최소 2명 ~ 최대 000명
  public static let reportCrewCreateMembersPlaceholder = L10n.tr("Localizable", "report_crew_create_members_placeholder", fallback: "최소 2명 ~ 최대 000명")
  /// 종료일
  public static let reportCrewCreatePeriodEnd = L10n.tr("Localizable", "report_crew_create_period_end", fallback: "종료일")
  /// 크루 모집기간
  public static let reportCrewCreatePeriodLabel = L10n.tr("Localizable", "report_crew_create_period_label", fallback: "크루 모집기간")
  /// 시작일
  public static let reportCrewCreatePeriodStart = L10n.tr("Localizable", "report_crew_create_period_start", fallback: "시작일")
  /// 모임장소
  public static let reportCrewCreatePlaceLabel = L10n.tr("Localizable", "report_crew_create_place_label", fallback: "모임장소")
  /// 장소선택
  public static let reportCrewCreatePlaceSelect = L10n.tr("Localizable", "report_crew_create_place_select", fallback: "장소선택")
  /// 지역
  public static let reportCrewCreateRegionLabel = L10n.tr("Localizable", "report_crew_create_region_label", fallback: "지역")
  /// 지역선택
  public static let reportCrewCreateRegionSelect = L10n.tr("Localizable", "report_crew_create_region_select", fallback: "지역선택")
  /// 방 만들기
  public static let reportCrewCreateSubmit = L10n.tr("Localizable", "report_crew_create_submit", fallback: "방 만들기")
  /// 제목
  public static let reportCrewCreateTitleLabel = L10n.tr("Localizable", "report_crew_create_title_label", fallback: "제목")
  /// 제목을 작성해주세요
  public static let reportCrewCreateTitlePlaceholder = L10n.tr("Localizable", "report_crew_create_title_placeholder", fallback: "제목을 작성해주세요")
  /// 현재: %@/%@명 신청 (%@%% 크루 성사!)
  public static func reportCrewCurrent(_ p1: Any, _ p2: Any, _ p3: Any) -> String {
    return L10n.tr("Localizable", "report_crew_current", String(describing: p1), String(describing: p2), String(describing: p3), fallback: "현재: %@/%@명 신청 (%@%% 크루 성사!)")
  }
  /// 아직 크루가 없어요
  public static let reportCrewEmpty = L10n.tr("Localizable", "report_crew_empty", fallback: "아직 크루가 없어요")
  /// 크루 보기
  public static let reportCrewListApply = L10n.tr("Localizable", "report_crew_list_apply", fallback: "크루 보기")
  /// %@개 크루 보기
  public static func reportCrewListApplyCount(_ p1: Any) -> String {
    return L10n.tr("Localizable", "report_crew_list_apply_count", String(describing: p1), fallback: "%@개 크루 보기")
  }
  /// 정원 %@명
  public static func reportCrewListCapacity(_ p1: Any) -> String {
    return L10n.tr("Localizable", "report_crew_list_capacity", String(describing: p1), fallback: "정원 %@명")
  }
  /// 마감 D-%@
  public static func reportCrewListDeadline(_ p1: Any) -> String {
    return L10n.tr("Localizable", "report_crew_list_deadline", String(describing: p1), fallback: "마감 D-%@")
  }
  /// 참가비
  public static let reportCrewListFee = L10n.tr("Localizable", "report_crew_list_fee", fallback: "참가비")
  /// %@ 이상
  public static func reportCrewListFeeOver(_ p1: Any) -> String {
    return L10n.tr("Localizable", "report_crew_list_fee_over", String(describing: p1), fallback: "%@ 이상")
  }
  /// %@ 이하
  public static func reportCrewListFeeUnder(_ p1: Any) -> String {
    return L10n.tr("Localizable", "report_crew_list_fee_under", String(describing: p1), fallback: "%@ 이하")
  }
  /// 무료
  public static let reportCrewListFree = L10n.tr("Localizable", "report_crew_list_free", fallback: "무료")
  /// 신규
  public static let reportCrewListLeaderNew = L10n.tr("Localizable", "report_crew_list_leader_new", fallback: "신규")
  /// 임장 D-%@
  public static func reportCrewListMeeting(_ p1: Any) -> String {
    return L10n.tr("Localizable", "report_crew_list_meeting", String(describing: p1), fallback: "임장 D-%@")
  }
  /// 다음 주
  public static let reportCrewListNextWeek = L10n.tr("Localizable", "report_crew_list_next_week", fallback: "다음 주")
  /// 오픈 D-%@
  public static func reportCrewListOpen(_ p1: Any) -> String {
    return L10n.tr("Localizable", "report_crew_list_open", String(describing: p1), fallback: "오픈 D-%@")
  }
  /// 물건 %@곳
  public static func reportCrewListPropertyCount(_ p1: Any) -> String {
    return L10n.tr("Localizable", "report_crew_list_property_count", String(describing: p1), fallback: "물건 %@곳")
  }
  /// %@ ~ %@
  public static func reportCrewListRange(_ p1: Any, _ p2: Any) -> String {
    return L10n.tr("Localizable", "report_crew_list_range", String(describing: p1), String(describing: p2), fallback: "%@ ~ %@")
  }
  /// ★ %@
  public static func reportCrewListRating(_ p1: Any) -> String {
    return L10n.tr("Localizable", "report_crew_list_rating", String(describing: p1), fallback: "★ %@")
  }
  /// 모집중 · 모집예정
  public static let reportCrewListRecruitingUpcoming = L10n.tr("Localizable", "report_crew_list_recruiting_upcoming", fallback: "모집중 · 모집예정")
  /// 지역
  public static let reportCrewListRegion = L10n.tr("Localizable", "report_crew_list_region", fallback: "지역")
  /// 전체
  public static let reportCrewListRegionAll = L10n.tr("Localizable", "report_crew_list_region_all", fallback: "전체")
  /// %@ 외 %@
  public static func reportCrewListRegionMore(_ p1: Any, _ p2: Any) -> String {
    return L10n.tr("Localizable", "report_crew_list_region_more", String(describing: p1), String(describing: p2), fallback: "%@ 외 %@")
  }
  /// 전국
  public static let reportCrewListRegionNationwide = L10n.tr("Localizable", "report_crew_list_region_nationwide", fallback: "전국")
  /// 남은 %@자리
  public static func reportCrewListRemaining(_ p1: Any) -> String {
    return L10n.tr("Localizable", "report_crew_list_remaining", String(describing: p1), fallback: "남은 %@자리")
  }
  /// %@/%@명
  public static func reportCrewListSeat(_ p1: Any, _ p2: Any) -> String {
    return L10n.tr("Localizable", "report_crew_list_seat", String(describing: p1), String(describing: p2), fallback: "%@/%@명")
  }
  /// 마감 임박순
  public static let reportCrewListSortDeadlineAsc = L10n.tr("Localizable", "report_crew_list_sort_deadline_asc", fallback: "마감 임박순")
  /// 마감 늦은순
  public static let reportCrewListSortDeadlineDesc = L10n.tr("Localizable", "report_crew_list_sort_deadline_desc", fallback: "마감 늦은순")
  /// 참가비 낮은순
  public static let reportCrewListSortFeeAsc = L10n.tr("Localizable", "report_crew_list_sort_fee_asc", fallback: "참가비 낮은순")
  /// 참가비 높은순
  public static let reportCrewListSortFeeDesc = L10n.tr("Localizable", "report_crew_list_sort_fee_desc", fallback: "참가비 높은순")
  /// 남은 자리 적은순
  public static let reportCrewListSortRemainingAsc = L10n.tr("Localizable", "report_crew_list_sort_remaining_asc", fallback: "남은 자리 적은순")
  /// 남은 자리 많은순
  public static let reportCrewListSortRemainingDesc = L10n.tr("Localizable", "report_crew_list_sort_remaining_desc", fallback: "남은 자리 많은순")
  /// 이번 주
  public static let reportCrewListThisWeek = L10n.tr("Localizable", "report_crew_list_this_week", fallback: "이번 주")
  /// 이번 주말
  public static let reportCrewListThisWeekend = L10n.tr("Localizable", "report_crew_list_this_weekend", fallback: "이번 주말")
  /// 모집예정
  public static let reportCrewListUpcoming = L10n.tr("Localizable", "report_crew_list_upcoming", fallback: "모집예정")
  /// 임장일
  public static let reportCrewListVisitDate = L10n.tr("Localizable", "report_crew_list_visit_date", fallback: "임장일")
  /// 이름: %@
  public static func reportCrewName(_ p1: Any) -> String {
    return L10n.tr("Localizable", "report_crew_name", String(describing: p1), fallback: "이름: %@")
  }
  /// 남은시간: %@일 남음
  public static func reportCrewRemainingDays(_ p1: Any) -> String {
    return L10n.tr("Localizable", "report_crew_remaining_days", String(describing: p1), fallback: "남은시간: %@일 남음")
  }
  /// 상태: [%@]
  public static func reportCrewStatus(_ p1: Any) -> String {
    return L10n.tr("Localizable", "report_crew_status", String(describing: p1), fallback: "상태: [%@]")
  }
  /// 크루 취소
  public static let reportCrewStatusCancelled = L10n.tr("Localizable", "report_crew_status_cancelled", fallback: "크루 취소")
  /// 마감
  public static let reportCrewStatusClosed = L10n.tr("Localizable", "report_crew_status_closed", fallback: "마감")
  /// 임장 완료
  public static let reportCrewStatusCompleted = L10n.tr("Localizable", "report_crew_status_completed", fallback: "임장 완료")
  /// 작성중
  public static let reportCrewStatusDraft = L10n.tr("Localizable", "report_crew_status_draft", fallback: "작성중")
  /// 미성사
  public static let reportCrewStatusFailed = L10n.tr("Localizable", "report_crew_status_failed", fallback: "미성사")
  /// 진행중
  public static let reportCrewStatusOngoing = L10n.tr("Localizable", "report_crew_status_ongoing", fallback: "진행중")
  /// 모집중
  public static let reportCrewStatusRecruiting = L10n.tr("Localizable", "report_crew_status_recruiting", fallback: "모집중")
  /// 성사
  public static let reportCrewStatusSuccess = L10n.tr("Localizable", "report_crew_status_success", fallback: "성사")
  /// 전체
  public static let reportFilterAll = L10n.tr("Localizable", "report_filter_all", fallback: "전체")
  /// 신청하기
  public static let reportLeaderApplyButton = L10n.tr("Localizable", "report_leader_apply_button", fallback: "신청하기")
  /// 영업일 기준 5일 이내 승인 완료될 예정이에요
  public static let reportLeaderApplyCompleteDesc = L10n.tr("Localizable", "report_leader_apply_complete_desc", fallback: "영업일 기준 5일 이내 승인 완료될 예정이에요")
  /// 크루장 신청완료
  public static let reportLeaderApplyCompleteTitle = L10n.tr("Localizable", "report_leader_apply_complete_title", fallback: "크루장 신청완료")
  /// 지금 바로 모임을 만들어보세요.
  public static let reportLeaderApplyDesc = L10n.tr("Localizable", "report_leader_apply_desc", fallback: "지금 바로 모임을 만들어보세요.")
  /// 크루장이 되면 임장크루를
  /// 모집할 수 있어요
  public static let reportLeaderApplyGuide = L10n.tr("Localizable", "report_leader_apply_guide", fallback: "크루장이 되면 임장크루를\n모집할 수 있어요")
  /// 크루장 신청하기
  public static let reportLeaderApplySubmit = L10n.tr("Localizable", "report_leader_apply_submit", fallback: "크루장 신청하기")
  /// 크루장 신청하실래요?
  public static let reportLeaderApplyTitle = L10n.tr("Localizable", "report_leader_apply_title", fallback: "크루장 신청하실래요?")
  /// 크루 만들기
  public static let reportLeaderBannerButton = L10n.tr("Localizable", "report_leader_banner_button", fallback: "크루 만들기")
  /// 크루장이 되셨어요!
  public static let reportLeaderBannerTitle = L10n.tr("Localizable", "report_leader_banner_title", fallback: "크루장이 되셨어요!")
  /// 진행 크루 %@
  public static func reportLeaderCenterActiveCount(_ p1: Any) -> String {
    return L10n.tr("Localizable", "report_leader_center_active_count", String(describing: p1), fallback: "진행 크루 %@")
  }
  /// 크루원
  public static let reportLeaderCenterCrewMember = L10n.tr("Localizable", "report_leader_center_crew_member", fallback: "크루원")
  /// 프로필 수정
  public static let reportLeaderCenterEditProfile = L10n.tr("Localizable", "report_leader_center_edit_profile", fallback: "프로필 수정")
  /// 해당하는 크루가 없어요.
  public static let reportLeaderCenterEmpty = L10n.tr("Localizable", "report_leader_center_empty", fallback: "해당하는 크루가 없어요.")
  /// 취소
  public static let reportLeaderCenterFilterCancelled = L10n.tr("Localizable", "report_leader_center_filter_cancelled", fallback: "취소")
  /// 성사/완료
  public static let reportLeaderCenterFilterDone = L10n.tr("Localizable", "report_leader_center_filter_done", fallback: "성사/완료")
  /// 작성 중
  public static let reportLeaderCenterFilterDraft = L10n.tr("Localizable", "report_leader_center_filter_draft", fallback: "작성 중")
  /// 내 크루
  public static let reportLeaderCenterMyCrew = L10n.tr("Localizable", "report_leader_center_my_crew", fallback: "내 크루")
  /// 리뷰 %@
  public static func reportLeaderCenterReviewCount(_ p1: Any) -> String {
    return L10n.tr("Localizable", "report_leader_center_review_count", String(describing: p1), fallback: "리뷰 %@")
  }
  /// 받은 리뷰
  public static let reportLeaderCenterReviews = L10n.tr("Localizable", "report_leader_center_reviews", fallback: "받은 리뷰")
  /// 정산 내역
  public static let reportLeaderCenterSettlement = L10n.tr("Localizable", "report_leader_center_settlement", fallback: "정산 내역")
  /// %@월 예정 %@
  public static func reportLeaderCenterSettlementExpected(_ p1: Any, _ p2: Any) -> String {
    return L10n.tr("Localizable", "report_leader_center_settlement_expected", String(describing: p1), String(describing: p2), fallback: "%@월 예정 %@")
  }
  /// 성사까지 %@명
  public static func reportLeaderCenterSuccessRemaining(_ p1: Any) -> String {
    return L10n.tr("Localizable", "report_leader_center_success_remaining", String(describing: p1), fallback: "성사까지 %@명")
  }
  /// 소개 템플릿
  public static let reportLeaderCenterTemplate = L10n.tr("Localizable", "report_leader_center_template", fallback: "소개 템플릿")
  /// %@개
  public static func reportLeaderCenterTemplateCount(_ p1: Any) -> String {
    return L10n.tr("Localizable", "report_leader_center_template_count", String(describing: p1), fallback: "%@개")
  }
  /// 크루장 센터
  public static let reportLeaderCenterTitle = L10n.tr("Localizable", "report_leader_center_title", fallback: "크루장 센터")
  /// 경력
  public static let reportLeaderProfileCareer = L10n.tr("Localizable", "report_leader_profile_career", fallback: "경력")
  /// 약력으로 소개할만한 경력을 입력해주세요
  public static let reportLeaderProfileCareerDesc = L10n.tr("Localizable", "report_leader_profile_career_desc", fallback: "약력으로 소개할만한 경력을 입력해주세요")
  /// 경력을 입력해주세요
  public static let reportLeaderProfileCareerPlaceholder = L10n.tr("Localizable", "report_leader_profile_career_placeholder", fallback: "경력을 입력해주세요")
  /// 투자 경력(년)을 숫자로 입력해주세요
  public static let reportLeaderProfileCareerYearsPlaceholder = L10n.tr("Localizable", "report_leader_profile_career_years_placeholder", fallback: "투자 경력(년)을 숫자로 입력해주세요")
  /// 연락처
  public static let reportLeaderProfileContact = L10n.tr("Localizable", "report_leader_profile_contact", fallback: "연락처")
  /// 왜 연락처를 받는지
  public static let reportLeaderProfileContactDesc = L10n.tr("Localizable", "report_leader_profile_contact_desc", fallback: "왜 연락처를 받는지")
  /// 연락처를 입력해주세요
  public static let reportLeaderProfileContactPlaceholder = L10n.tr("Localizable", "report_leader_profile_contact_placeholder", fallback: "연락처를 입력해주세요")
  /// 프로필 이미지
  public static let reportLeaderProfileImage = L10n.tr("Localizable", "report_leader_profile_image", fallback: "프로필 이미지")
  /// 크루장 소개
  public static let reportLeaderProfileIntro = L10n.tr("Localizable", "report_leader_profile_intro", fallback: "크루장 소개")
  /// 글을 작성해주세요
  public static let reportLeaderProfileIntroPlaceholder = L10n.tr("Localizable", "report_leader_profile_intro_placeholder", fallback: "글을 작성해주세요")
  /// 링크
  public static let reportLeaderProfileLink = L10n.tr("Localizable", "report_leader_profile_link", fallback: "링크")
  /// 추가하기
  public static let reportLeaderProfileLinkAdd = L10n.tr("Localizable", "report_leader_profile_link_add", fallback: "추가하기")
  /// 부동산 관련 활동중인 SNS 링크를 추가해주세요
  public static let reportLeaderProfileLinkDesc = L10n.tr("Localizable", "report_leader_profile_link_desc", fallback: "부동산 관련 활동중인 SNS 링크를 추가해주세요")
  /// 링크를 입력해주세요
  public static let reportLeaderProfileLinkPlaceholder = L10n.tr("Localizable", "report_leader_profile_link_placeholder", fallback: "링크를 입력해주세요")
  /// 임장보고서
  public static let reportLeaderProfileReport = L10n.tr("Localizable", "report_leader_profile_report", fallback: "임장보고서")
  /// 본인이 직접 작성한 임장보고서를 올려주세요
  public static let reportLeaderProfileReportDesc = L10n.tr("Localizable", "report_leader_profile_report_desc", fallback: "본인이 직접 작성한 임장보고서를 올려주세요")
  /// 파일을 선택해주세요
  public static let reportLeaderProfileReportPlaceholder = L10n.tr("Localizable", "report_leader_profile_report_placeholder", fallback: "파일을 선택해주세요")
  /// 파일선택
  public static let reportLeaderProfileReportSelect = L10n.tr("Localizable", "report_leader_profile_report_select", fallback: "파일선택")
  /// 제출
  public static let reportLeaderProfileSubmit = L10n.tr("Localizable", "report_leader_profile_submit", fallback: "제출")
  /// 크루장 프로필을 작성해주세요
  public static let reportLeaderProfileTitle = L10n.tr("Localizable", "report_leader_profile_title", fallback: "크루장 프로필을 작성해주세요")
  /// 다시 신청하기
  public static let reportLeaderReapplyButton = L10n.tr("Localizable", "report_leader_reapply_button", fallback: "다시 신청하기")
  /// 활동 재개는 고객센터로 문의해주세요
  public static let reportLeaderStatusInactiveDesc = L10n.tr("Localizable", "report_leader_status_inactive_desc", fallback: "활동 재개는 고객센터로 문의해주세요")
  /// 크루장 활동이 휴면 상태예요
  public static let reportLeaderStatusInactiveTitle = L10n.tr("Localizable", "report_leader_status_inactive_title", fallback: "크루장 활동이 휴면 상태예요")
  /// 심사 결과는 알림으로 알려드릴게요
  public static let reportLeaderStatusPendingDesc = L10n.tr("Localizable", "report_leader_status_pending_desc", fallback: "심사 결과는 알림으로 알려드릴게요")
  /// 크루장 신청을 심사하고 있어요
  public static let reportLeaderStatusPendingTitle = L10n.tr("Localizable", "report_leader_status_pending_title", fallback: "크루장 신청을 심사하고 있어요")
  /// 신청 내용을 보완해 다시 신청해주세요
  public static let reportLeaderStatusRejectedDesc = L10n.tr("Localizable", "report_leader_status_rejected_desc", fallback: "신청 내용을 보완해 다시 신청해주세요")
  /// 크루장 신청이 거절됐어요
  public static let reportLeaderStatusRejectedTitle = L10n.tr("Localizable", "report_leader_status_rejected_title", fallback: "크루장 신청이 거절됐어요")
  /// 자세한 내용은 고객센터로 문의해주세요
  public static let reportLeaderStatusSuspendedDesc = L10n.tr("Localizable", "report_leader_status_suspended_desc", fallback: "자세한 내용은 고객센터로 문의해주세요")
  /// 크루장 활동이 정지됐어요
  public static let reportLeaderStatusSuspendedTitle = L10n.tr("Localizable", "report_leader_status_suspended_title", fallback: "크루장 활동이 정지됐어요")
  /// 진행중인 크루
  public static let reportOngoingCrew = L10n.tr("Localizable", "report_ongoing_crew", fallback: "진행중인 크루")
  /// 지번
  public static let reportPlaceJibun = L10n.tr("Localizable", "report_place_jibun", fallback: "지번")
  /// 이 위치로 주소 선택
  public static let reportPlaceMapConfirm = L10n.tr("Localizable", "report_place_map_confirm", fallback: "이 위치로 주소 선택")
  /// 지도를 움직여 위치를 이동해요
  public static let reportPlaceMapHint = L10n.tr("Localizable", "report_place_map_hint", fallback: "지도를 움직여 위치를 이동해요")
  /// 이 위치에는 주소가 없어요
  public static let reportPlaceMapNoAddress = L10n.tr("Localizable", "report_place_map_no_address", fallback: "이 위치에는 주소가 없어요")
  /// 지도에서 위치 선택
  public static let reportPlaceMapTitle = L10n.tr("Localizable", "report_place_map_title", fallback: "지도에서 위치 선택")
  /// 도로명
  public static let reportPlaceRoad = L10n.tr("Localizable", "report_place_road", fallback: "도로명")
  /// 검색 결과가 없어요
  public static let reportPlaceSearchEmpty = L10n.tr("Localizable", "report_place_search_empty", fallback: "검색 결과가 없어요")
  /// 지역명(동/리) + 건물명(아파트명)
  public static let reportPlaceSearchGuideBuilding = L10n.tr("Localizable", "report_place_search_guide_building", fallback: "지역명(동/리) + 건물명(아파트명)")
  /// 예) 분당 주공 / 연수동 주공 3차
  public static let reportPlaceSearchGuideBuildingExample = L10n.tr("Localizable", "report_place_search_guide_building_example", fallback: "예) 분당 주공 / 연수동 주공 3차")
  /// 지역명(동/리) + 번지
  public static let reportPlaceSearchGuideJibun = L10n.tr("Localizable", "report_place_search_guide_jibun", fallback: "지역명(동/리) + 번지")
  /// 예) 삼평동 681 / 제주 영평동 2181
  public static let reportPlaceSearchGuideJibunExample = L10n.tr("Localizable", "report_place_search_guide_jibun_example", fallback: "예) 삼평동 681 / 제주 영평동 2181")
  /// 사서함명 + 번호
  public static let reportPlaceSearchGuidePobox = L10n.tr("Localizable", "report_place_search_guide_pobox", fallback: "사서함명 + 번호")
  /// 예) 분당우체국사서함 1~100
  public static let reportPlaceSearchGuidePoboxExample = L10n.tr("Localizable", "report_place_search_guide_pobox_example", fallback: "예) 분당우체국사서함 1~100")
  /// 도로명 + 건물번호
  public static let reportPlaceSearchGuideRoad = L10n.tr("Localizable", "report_place_search_guide_road", fallback: "도로명 + 건물번호")
  /// 예) 판교역로 235 / 제주 첨단로 242
  public static let reportPlaceSearchGuideRoadExample = L10n.tr("Localizable", "report_place_search_guide_road_example", fallback: "예) 판교역로 235 / 제주 첨단로 242")
  /// 아래와 같은 조합으로 검색을 하시면 더욱 정확한 결과가 검색돼요.
  public static let reportPlaceSearchGuideTitle = L10n.tr("Localizable", "report_place_search_guide_title", fallback: "아래와 같은 조합으로 검색을 하시면 더욱 정확한 결과가 검색돼요.")
  /// 지도에서 위치 선택
  public static let reportPlaceSearchMap = L10n.tr("Localizable", "report_place_search_map", fallback: "지도에서 위치 선택")
  /// 지번 · 도로명 · 건물명으로 검색
  public static let reportPlaceSearchPlaceholder = L10n.tr("Localizable", "report_place_search_placeholder", fallback: "지번 · 도로명 · 건물명으로 검색")
  /// 주소지 검색
  public static let reportPlaceSearchTitle = L10n.tr("Localizable", "report_place_search_title", fallback: "주소지 검색")
  /// 서비스 가능 지역
  public static let reportPlaceServiceAvailable = L10n.tr("Localizable", "report_place_service_available", fallback: "서비스 가능 지역")
  /// 임장크루
  public static let reportTitle = L10n.tr("Localizable", "report_title", fallback: "임장크루")
  /// 선택하기
  public static let reportVisitDateConfirm = L10n.tr("Localizable", "report_visit_date_confirm", fallback: "선택하기")
  /// 종료 시간
  public static let reportVisitDateEndTime = L10n.tr("Localizable", "report_visit_date_end_time", fallback: "종료 시간")
  /// 시
  public static let reportVisitDateHour = L10n.tr("Localizable", "report_visit_date_hour", fallback: "시")
  /// 분
  public static let reportVisitDateMinute = L10n.tr("Localizable", "report_visit_date_minute", fallback: "분")
  /// 날짜 선택
  public static let reportVisitDateSelectDate = L10n.tr("Localizable", "report_visit_date_select_date", fallback: "날짜 선택")
  /// 시간 선택
  public static let reportVisitDateSelectTime = L10n.tr("Localizable", "report_visit_date_select_time", fallback: "시간 선택")
  /// 시작 시간
  public static let reportVisitDateStartTime = L10n.tr("Localizable", "report_visit_date_start_time", fallback: "시작 시간")
  /// 소재지
  public static let rightsAddress = L10n.tr("Localizable", "rights_address", fallback: "소재지")
  /// 확정일자
  public static let rightsConfirmedDate = L10n.tr("Localizable", "rights_confirmed_date", fallback: "확정일자")
  /// 보증금
  public static let rightsDeposit = L10n.tr("Localizable", "rights_deposit", fallback: "보증금")
  /// 월세
  public static let rightsMonthlyRent = L10n.tr("Localizable", "rights_monthly_rent", fallback: "월세")
  /// 전입신고일
  public static let rightsMoveInDate = L10n.tr("Localizable", "rights_move_in_date", fallback: "전입신고일")
  /// 점유자 정보가 없습니다
  public static let rightsNoOccupant = L10n.tr("Localizable", "rights_no_occupant", fallback: "점유자 정보가 없습니다")
  /// 점유기간
  public static let rightsOccupationPeriod = L10n.tr("Localizable", "rights_occupation_period", fallback: "점유기간")
  /// 용도
  public static let rightsPurpose = L10n.tr("Localizable", "rights_purpose", fallback: "용도")
  /// 채무자
  public static let rightsRoleDebtor = L10n.tr("Localizable", "rights_role_debtor", fallback: "채무자")
  /// 소유자
  public static let rightsRoleOwner = L10n.tr("Localizable", "rights_role_owner", fallback: "소유자")
  /// 임차인
  public static let rightsRoleTenant = L10n.tr("Localizable", "rights_role_tenant", fallback: "임차인")
  /// 임차인
  public static let rightsTenantTitle = L10n.tr("Localizable", "rights_tenant_title", fallback: "임차인")
  /// 상업
  public static let rightsUseCommercial = L10n.tr("Localizable", "rights_use_commercial", fallback: "상업")
  /// 사무실
  public static let rightsUseOffice = L10n.tr("Localizable", "rights_use_office", fallback: "사무실")
  /// 주거
  public static let rightsUseResidential = L10n.tr("Localizable", "rights_use_residential", fallback: "주거")
  /// 전체삭제
  public static let searchDeleteAll = L10n.tr("Localizable", "search_delete_all", fallback: "전체삭제")
  /// 적용
  public static let searchFilterApply = L10n.tr("Localizable", "search_filter_apply", fallback: "적용")
  /// 지역 선택
  public static let searchFilterLocation = L10n.tr("Localizable", "search_filter_location", fallback: "지역 선택")
  /// 정렬
  public static let searchFilterSort = L10n.tr("Localizable", "search_filter_sort", fallback: "정렬")
  /// 검색어를 한 글자 이상 작성해주세요
  public static let searchMinLength = L10n.tr("Localizable", "search_min_length", fallback: "검색어를 한 글자 이상 작성해주세요")
  /// 검색 결과가 없어요
  public static let searchNoResult = L10n.tr("Localizable", "search_no_result", fallback: "검색 결과가 없어요")
  /// 경매 번호
  public static let searchPlaceholder1 = L10n.tr("Localizable", "search_placeholder1", fallback: "경매 번호")
  /// 주소 검색
  public static let searchPlaceholder2 = L10n.tr("Localizable", "search_placeholder2", fallback: "주소 검색")
  /// 최근 검색어
  public static let searchRecent = L10n.tr("Localizable", "search_recent", fallback: "최근 검색어")
  /// 최근 검색 내역이 없어요
  public static let searchRecentNone = L10n.tr("Localizable", "search_recent_none", fallback: "최근 검색 내역이 없어요")
  /// 회원 이용약관
  public static let settingAgreement = L10n.tr("Localizable", "setting_agreement", fallback: "회원 이용약관")
  /// 로그아웃 하시겠어요?
  public static let settingAlertLogout = L10n.tr("Localizable", "setting_alert_logout", fallback: "로그아웃 하시겠어요?")
  /// 1:1 문의
  public static let settingChat = L10n.tr("Localizable", "setting_chat", fallback: "1:1 문의")
  /// 크루장 센터
  public static let settingCrewLeaderCenter = L10n.tr("Localizable", "setting_crew_leader_center", fallback: "크루장 센터")
  /// 로그인
  public static let settingLogin = L10n.tr("Localizable", "setting_login", fallback: "로그인")
  /// 로그아웃
  public static let settingLogout = L10n.tr("Localizable", "setting_logout", fallback: "로그아웃")
  /// 내 크루
  public static let settingMyCrew = L10n.tr("Localizable", "setting_my_crew", fallback: "내 크루")
  /// 알림
  public static let settingNoti = L10n.tr("Localizable", "setting_noti", fallback: "알림")
  /// 알림 수신에 동의했어요.
  public static let settingNotiAgree = L10n.tr("Localizable", "setting_noti_agree", fallback: "알림 수신에 동의했어요.")
  /// 알림 수신을 거부했어요.
  public static let settingNotiDecline = L10n.tr("Localizable", "setting_noti_decline", fallback: "알림 수신을 거부했어요.")
  /// 중요한 정보를 알림으로 전달드려요.
  public static let settingNotiDescription = L10n.tr("Localizable", "setting_noti_description", fallback: "중요한 정보를 알림으로 전달드려요.")
  /// 알림 설정 관리
  public static let settingNotificationManage = L10n.tr("Localizable", "setting_notification_manage", fallback: "알림 설정 관리")
  /// 오픈소스 라이선스 보기
  public static let settingOpenLicense = L10n.tr("Localizable", "setting_open_license", fallback: "오픈소스 라이선스 보기")
  /// 개인정보처리방침
  public static let settingPrivacyPolicy = L10n.tr("Localizable", "setting_privacy policy", fallback: "개인정보처리방침")
  /// 최근 본 매물이 없어요.
  public static let settingRecentViewNone = L10n.tr("Localizable", "setting_recent_view_none", fallback: "최근 본 매물이 없어요.")
  /// 최근 본 매물
  public static let settingRecentViewSales = L10n.tr("Localizable", "setting_recent_view_sales", fallback: "최근 본 매물")
  /// 보고서 구매 내역
  public static let settingReportSalesHistory = L10n.tr("Localizable", "setting_report_sales_history", fallback: "보고서 구매 내역")
  /// 서비스 운영정책
  public static let settingServiceOperationPolicy = L10n.tr("Localizable", "setting_service_operation_policy", fallback: "서비스 운영정책")
  /// 탈퇴하기
  public static let settingSignout = L10n.tr("Localizable", "setting_signout", fallback: "탈퇴하기")
  /// 서비스 약관
  public static let settingTerms = L10n.tr("Localizable", "setting_terms", fallback: "서비스 약관")
  /// 업데이트하기
  public static let settingUpdate = L10n.tr("Localizable", "setting_update", fallback: "업데이트하기")
  /// 탈퇴 전 안내 사항을 모두 확인했어요.
  public static let signoutCheckComment = L10n.tr("Localizable", "signout_check_comment", fallback: "탈퇴 전 안내 사항을 모두 확인했어요.")
  /// 고객님의 개인정보는 개인정보처리 방침에 따라 완전하게 삭제돼요.
  public static let signoutDescription1 = L10n.tr("Localizable", "signout_description1", fallback: "고객님의 개인정보는 개인정보처리 방침에 따라 완전하게 삭제돼요.")
  /// 사용하신 아이디는 다시 사용할 수 없어요.
  public static let signoutDescription2 = L10n.tr("Localizable", "signout_description2", fallback: "사용하신 아이디는 다시 사용할 수 없어요.")
  /// 탈퇴하시나요?
  /// 탈퇴 전 안내 사항을 반드시 확인해주세요.
  public static let signoutTitle = L10n.tr("Localizable", "signout_title", fallback: "탈퇴하시나요?\n탈퇴 전 안내 사항을 반드시 확인해주세요.")
  /// 홈
  public static let tabHome = L10n.tr("Localizable", "tab_home", fallback: "홈")
  /// 관심
  public static let tabInterest = L10n.tr("Localizable", "tab_interest", fallback: "관심")
  /// 임장보고서
  public static let tabReport = L10n.tr("Localizable", "tab_report", fallback: "임장보고서")
  /// 설정
  public static let tabSetting = L10n.tr("Localizable", "tab_setting", fallback: "설정")
  /// 상업
  public static let zoneCommercial = L10n.tr("Localizable", "zone_commercial", fallback: "상업")
  /// 전용주거
  public static let zoneExclusiveResidential = L10n.tr("Localizable", "zone_exclusive_residential", fallback: "전용주거")
  /// 일반주거
  public static let zoneGeneralResidential = L10n.tr("Localizable", "zone_general_residential", fallback: "일반주거")
  /// 공업
  public static let zoneIndustrial = L10n.tr("Localizable", "zone_industrial", fallback: "공업")
}
// swiftlint:enable explicit_type_interface function_parameter_count identifier_name line_length
// swiftlint:enable nesting type_body_length type_name vertical_whitespace_opening_braces

// MARK: - Implementation Details

extension L10n {
  private static func tr(_ table: String, _ key: String, _ args: CVarArg..., fallback value: String) -> String {
    let format = BundleToken.bundle.localizedString(forKey: key, value: value, table: table)
    return String(format: format, locale: Locale.current, arguments: args)
  }
}

// swiftlint:disable convenience_type
private final class BundleToken {
  static let bundle: Bundle = {
    #if SWIFT_PACKAGE
    return Bundle.module
    #else
    return Bundle(for: BundleToken.self)
    #endif
  }()
}
// swiftlint:enable convenience_type
