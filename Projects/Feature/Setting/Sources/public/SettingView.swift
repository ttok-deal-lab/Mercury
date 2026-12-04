//
//  SettingView.swift
//  MyPage
//
//  Created by 최수훈 on 11/5/25.
//

import SwiftUI
import Combine

import AppFoundation
import Domain
import UIComponent
import Router

public struct SettingView: View {
  
  // MARK: - private property
  @EnvironmentObject private var coordinator: NavigationCoordinator<FeatureRoute>
  private let items: [SettingItemType] = [
    .blockedUsers,
    .terms,
    .settingLogout,
    .signOut
  ]
  private var isNeedUpdate: Bool = true
  @Inject private var accessTokenManager: AccessTokenManagable
  @Inject private var configService: AppConfigService
  @State private var modelData: SettingModelData
  
  // MARK: - life cycle
  public init(settingUsecase: SettingUsecasable) {
    self.modelData = SettingModelData(settingUsecase: settingUsecase)
  }
  
  public var body: some View {
    ZStack {
      VStack(alignment: .leading, spacing: 0) {
        MercuryNavigationBar(L10n.tabSetting) {
          Button {
            coordinator.pop()
          } label: {
            Asset.Images.arrowLeft.image
          }
        }
        
        ForEach(items, id: \.self) { item in
          // 피그마 B1-6: 행 높이 64, 글자 Regular 17 neutral, 화살표 neutralSubtle.
          // 공통 행(MercuryMenuItemView)은 약관 화면도 써서 여기서만 맞춘다.
          MercuryMenuItemView(
            item: item.title,
            left: .textLabel,
            rightView: {
              Asset.Images.arrowRightNoShaftGray.image
                .renderingMode(.template)
                .foregroundStyle(Asset.Colors.neutralSubtle.color)
            }) {
              onTapItem(item)
            }
            .fonts(.bodyLargeRegular)
            .foregroundStyle(Asset.Colors.neutral.color)
            .frame(height: 64)
            .background(.white)
            .padding(.bottom, item.hasSectionGapBelow ? 10 : 0)
        }
        
        VStack(alignment: .leading, spacing: 0) {
          HStack() {
            Text("\(L10n.commonAppVersion) \(Bundle.main.appVersion)")
              .fonts(.bodySmallRegular)
              .foregroundStyle(Asset.Colors.neutralSubtler.color)
            
            // lateste > bundle version 일때 보여주기
            if configService.latestVersion
              .compareVersion(to: Bundle.main.appVersion) == .orderedDescending {
              Text(L10n.settingUpdate)
                .fonts(.bodySmallRegular)
                .foregroundStyle(Asset.Colors.neutralSubtler.color)
                .mercuryUnderLine()
                .task {
                  // TODO: 앱스토어 가기
                  //              if let url = URL(string: "itms-apps://itunes.apple.com/app/[@id]"),
                  //                                  UIApplication.shared.canOpenURL(url)
                  //              {
                  //                  if #available(iOS 10.0, *) {
                  //                      UIApplication.shared.open(url, options: [:], completionHandler: nil)
                  //                  } else {
                  //                      UIApplication.shared.openURL(url)
                  //                  }
                  //              }
                }
            }
          }
          
          Text("\(L10n.settingOpenLicense)")
            .fonts(.bodySmallRegular)
            .foregroundStyle(Asset.Colors.neutralSubtler.color)
            .mercuryUnderLine()
            .padding(.top, 16)
            .onTapGesture {
              // TODO: 오픈소스 라이선스 시트뷰 띄우기
              coordinator.push(.setting(SettingRoute(route: .license)))
            }
        }
        .padding(.top, 20)
        .padding(.leading, 20)
        
        Spacer()
      }
    }
    .background(Asset.Colors.neutralWeak.color)
    .navigationBarBackButtonHidden()
  }
  
  private func onTapItem(_ item: SettingItemType) {
    switch item {
      // MARK: - 1차 MVP 이후
      //    case .notification:
      //      navigationStream.send(.push(.setting(.init(route: .notification))))
    case .blockedUsers:
      coordinator.push(.setting(SettingRoute(route: .blockedUsers)))
    case .terms:
      coordinator.push(.terms(TermsRoute(route: .termsList)))
    case .settingLogout:
      // TODO: 모달 띄우기
      MercuryAlert.shared
        .present(
          type:
              .cancallable(
                information: .init(
                  title: "\(L10n.settingAlertLogout)",
                  description: "",
                  confirmButtonTitle: L10n.commonYes,
                  cancelButtonTitle: L10n.commonNo,
                  onConfirm: {
                    Task {
                      // 로컬 로그아웃은 기존처럼 서버 응답과 무관하게 완료한다.
                      // 401은 repository에서 이미 로그아웃된 상태로 흡수한다.
                      _ = try? await modelData.logout()
                      accessTokenManager.removeAccessToken()
                      coordinator.popToRoot()
                    }
                  },
                  onCancel: { }
                )
              )
        )
      
    case .signOut:
      coordinator.push(.setting(SettingRoute(route: .signOut)))
    }
  }
}

