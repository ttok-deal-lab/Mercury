import SwiftUI

import UIComponent

/// 휴면, 정지 계정 로그인 팝업(C12) 확인용 샘플 앱. 실제 OAuth 로그인은 하지 않는다.
@main
struct SignInEntry: App {
  var body: some Scene {
    WindowGroup {
      // 앱과 같이 알림창이 화면 위에 뜨게 한다.
      OverlayWindowView {
        ContentView()
      }
    }
  }
}
