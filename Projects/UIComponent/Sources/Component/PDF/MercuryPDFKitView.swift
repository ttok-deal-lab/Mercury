//
//  MercuryPDFKitView.swift
//  UIComponent
//
//  Created by 최수훈 on 12/5/26.
//

import PDFKit
import SwiftUI
import UIKit

/// PDFKit 의 PDFView 를 SwiftUI 로 감싼다. 위아래로 이어 넘기고, 보이는 쪽이 바뀌면 알려준다.
struct MercuryPDFKitView: UIViewRepresentable {
  /// 피그마 C8-1: 쪽을 화면 양옆에서 40 띄운 카드처럼 놓고 쪽 사이는 16 띄운다.
  private static let horizontalInset: CGFloat = 40
  private static let pageSpacing: CGFloat = 16

  let document: PDFDocument
  let backgroundColor: Color
  /// 쪽 여백을 화면 크기로 맞추려고 받는다.
  let containerWidth: CGFloat
  @Binding var currentPage: Int
  @Binding var pageCount: Int

  func makeUIView(context: Context) -> PDFView {
    let view = PDFView()
    view.displayMode = .singlePageContinuous
    view.displayDirection = .vertical
    view.autoScales = true
    view.backgroundColor = UIColor(backgroundColor)
    view.document = document
    applyMargins(to: view)
    context.coordinator.observe(view)
    context.coordinator.updatePage(of: view)
    return view
  }

  func updateUIView(_ view: PDFView, context: Context) {
    context.coordinator.parent = self
    if view.document !== document {
      view.document = document
      context.coordinator.updatePage(of: view)
    }
    applyMargins(to: view)
  }

  /// 쪽 여백은 쪽 좌표라 맞춤 배율만큼 줄어 보인다. 화면에서 정한 값이 되게 배율로 나눠 넣는다.
  private func applyMargins(to view: PDFView) {
    guard containerWidth > Self.horizontalInset * 2,
          let pageWidth = document.page(at: 0)?.bounds(for: view.displayBox).width, pageWidth > 0 else { return }
    let scale = (containerWidth - Self.horizontalInset * 2) / pageWidth
    let margins = UIEdgeInsets(
      top: Self.pageSpacing / scale,
      left: Self.horizontalInset / scale,
      bottom: 0,
      right: Self.horizontalInset / scale
    )
    guard view.pageBreakMargins != margins else { return }
    view.pageBreakMargins = margins
    // 여백이 바뀌면 맞춤 배율을 다시 계산한다.
    view.autoScales = true
  }

  func makeCoordinator() -> Coordinator {
    Coordinator(parent: self)
  }

  final class Coordinator: NSObject {
    var parent: MercuryPDFKitView
    private var observer: NSObjectProtocol?

    init(parent: MercuryPDFKitView) {
      self.parent = parent
    }

    deinit {
      if let observer {
        NotificationCenter.default.removeObserver(observer)
      }
    }

    func observe(_ view: PDFView) {
      observer = NotificationCenter.default.addObserver(
        forName: .PDFViewPageChanged,
        object: view,
        queue: .main
      ) { [weak self, weak view] _ in
        guard let self, let view else { return }
        self.updatePage(of: view)
      }
    }

    /// 쪽 번호는 1부터 센다.
    func updatePage(of view: PDFView) {
      guard let document = view.document else { return }
      let index = view.currentPage.map { document.index(for: $0) } ?? 0
      let page = index + 1
      let count = document.pageCount
      DispatchQueue.main.async { [parent] in
        if parent.currentPage != page { parent.currentPage = page }
        if parent.pageCount != count { parent.pageCount = count }
      }
    }
  }
}
