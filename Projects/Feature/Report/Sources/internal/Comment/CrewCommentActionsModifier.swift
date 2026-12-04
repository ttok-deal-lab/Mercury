//
//  CrewCommentActionsModifier.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import UIComponent

/// 댓글 ⋯ 메뉴 팝업과 신고 시트를 화면에 붙인다.
/// 메뉴가 화면 전체 위에 떠야 해서 댓글 목록이 아니라 화면 맨 바깥에 붙인다.
struct CrewCommentActionsModifier: ViewModifier {

  @Bindable var modelData: CrewCommentListModelData
  let communityUsecase: CrewCommunityUsecasable

  func body(content: Content) -> some View {
    content
      .overlayPreferenceValue(CrewCommentMenuAnchorKey.self) { anchor in
        GeometryReader { proxy in
          if let menu = modelData.menu, let anchor {
            menuOverlay(menu, buttonFrame: proxy[anchor], in: proxy.size)
          }
        }
      }
      .sheet(item: $modelData.reportTarget) { target in
        CrewContentReportSheetView(target: target, communityUsecase: communityUsecase)
      }
      .alert(error: $modelData.error)
  }

  // MARK: - private method

  private func menuOverlay(_ menu: CrewCommentMenuState, buttonFrame: CGRect, in size: CGSize) -> some View {
    let menuHeight = CrewCommentMenuView.height(itemCount: menu.items.count)
    // ⋯ 아래에 오른쪽을 맞춰 띄우고, 아래 공간이 모자라면 위로 띄운다.
    let x = min(buttonFrame.midX + 10, size.width - 20) - CrewCommentMenuView.width
    let below = buttonFrame.maxY + 2
    let y = below + menuHeight > size.height - 8 ? buttonFrame.minY - menuHeight - 2 : below
    return ZStack(alignment: .topLeading) {
      Color.clear
        .contentShape(Rectangle())
        .onTapGesture {
          modelData.closeMenu()
        }

      CrewCommentMenuView(items: menu.items) { item in
        modelData.select(item, for: menu.comment)
      }
      .offset(x: x, y: y)
    }
    .frame(width: size.width, height: size.height)
  }
}

extension View {
  func crewCommentActions(_ modelData: CrewCommentListModelData, communityUsecase: CrewCommunityUsecasable) -> some View {
    modifier(CrewCommentActionsModifier(modelData: modelData, communityUsecase: communityUsecase))
  }
}
