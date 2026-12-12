//
//  MercuryErrorDefine.swift
//  AppFoundation
//
//  Created by 송하민 on 8/4/24.
//

import Foundation

public enum MercuryErrorDefine: Int {
  
  // MARK: - Common
  
  /// 알 수 없는 에러
  case unknown = 1000
  /// 온라인이 아님
  case failToConnectInternet
  /// 정상 server status code가 아님
  case failToStatusCodes
  /// Data를 JSON으로 파싱하지 못함
  case failToDeserializedDataToJSON
  /// 최상단 뷰를 찾을 수 없음
  case failToLoadTopWindow
  /// 유저 정보를 찾을 수 없음
  case notFoundUser
  /// 디바이스 정보를 찾을 수 없음
  case notFoundDeviceUUID
  
  
  // MARK: - Map
  
  /// 알 수 없는 위치권한 상태
  case unknownLocationAuthenticationStatus = 2000
  /// 사용자 위치정보 없음
  case failToGetUserLocationCoordinate
  
  
  // MARK: - SignIn
  
  /// 로그인 시도했으나 리턴 nil
  case nilFromSignIn = 3000
  /// accessToken이 없음
  case noOauthToken
  
  
  // MARK: - Crew
  
  /// 이미 크루장 신청·활동 중 (409)
  case crewLeaderAlreadyApplied = 4000
  /// 첨부 파일 5MB 초과
  case crewFileTooLarge
  /// 같은 날 시간이 겹치는 크루가 있음 (409)
  case crewScheduleTimeConflict
  /// 크루 입력값이 서버 정책에 맞지 않음 (400)
  case crewInvalidRequest
}

