//
//  FormFocusNavigationModifier.swift
//  Report
//
//  Created by 최수훈 on 10/10/26.
//

import SwiftUI

/// 폼 입력 필드 사이를 키보드 위 툴바(이전 · 다음 · 닫기) 와 return 키로 이동시킨다.
/// 숫자 · 전화번호 키패드와 TextEditor 는 return 으로 다음 칸에 갈 수 없어 툴바가 필요하다.
/// ScrollView 에 붙이고, 각 필드에는 `formFocusField(_:equals:)` 를 붙인다.
struct FormFocusNavigationModifier<Field: Hashable>: ViewModifier {
  let focus: FocusState<Field?>.Binding
  /// 화면에 보이는 순서. 조건부 필드가 있어 호출부에서 매번 계산해 넘긴다.
  let order: [Field]
  /// 키보드 툴바는 키보드가 올라온 뒤 다시 그려지지 않아 버튼이 처음 값을 잡고 있다.
  /// 순서를 참조 타입에 담아 두어 툴바 버튼이 항상 최신 순서로 이동하게 한다.
  @State private var latestOrder = FormFocusOrderBox<Field>()
  
  func body(content: Content) -> some View {
    ScrollViewReader { proxy in
      content
        .submitLabel(.next)
        .onChange(of: order, initial: true) { _, newValue in
          latestOrder.fields = newValue
        }
        .onSubmit { move(by: 1, proxy: proxy) }
        .toolbar {
          // 같은 이유로 활성 · 비활성을 쓰지 않고, 처음 · 마지막 칸 처리는 move 에서 한다.
          ToolbarItemGroup(placement: .keyboard) {
            Button {
              move(by: -1, proxy: proxy)
            } label: {
              Image(systemName: "chevron.up")
            }
            
            Button {
              move(by: 1, proxy: proxy)
            } label: {
              Image(systemName: "chevron.down")
            }
            
            Spacer()
            
            Button {
              focus.wrappedValue = nil
            } label: {
              Image(systemName: "keyboard.chevron.compact.down")
            }
          }
        }
    }
  }
  
  /// 첫 칸에서 위로는 머물고, 마지막 칸에서 아래(return) 는 키보드를 내린다.
  /// 옮겨 간 필드가 키보드에 가리지 않도록 화면 가운데로 스크롤한다.
  private func move(by offset: Int, proxy: ScrollViewProxy) {
    let fields = latestOrder.fields
    guard let current = focus.wrappedValue, let currentIndex = fields.firstIndex(of: current) else { return }
    let nextIndex = currentIndex + offset
    guard nextIndex >= 0 else { return }
    guard fields.indices.contains(nextIndex) else {
      focus.wrappedValue = nil
      return
    }
    let target = fields[nextIndex]
    focus.wrappedValue = target
    withAnimation {
      proxy.scrollTo(target, anchor: .center)
    }
  }
}

extension View {
  func formFocusNavigation<Field: Hashable>(_ focus: FocusState<Field?>.Binding, order: [Field]) -> some View {
    modifier(FormFocusNavigationModifier(focus: focus, order: order))
  }
  
  /// 포커스 바인딩과 스크롤 위치(id) 를 함께 건다.
  func formFocusField<Field: Hashable>(_ focus: FocusState<Field?>.Binding, equals value: Field) -> some View {
    focused(focus, equals: value)
      .id(value)
  }
}
