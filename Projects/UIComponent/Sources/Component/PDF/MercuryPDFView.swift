//
//  MercuryPDFView.swift
//  UIComponent
//
//  Created by 최수훈 on 12/5/26.
//

import PDFKit
import SwiftUI

/// PDF 뷰어. 주소에서 받아 오거나 가진 데이터를 그대로 보여준다.
/// Feature 는 UIKit 을 가져올 수 없어 PDFKit 을 이 컴포넌트 안에 둔다.
public struct MercuryPDFView: View {

  private enum Source {
    case url(URL)
    case data(Data)
  }

  private let source: Source
  private let backgroundColor: Color
  @Binding private var currentPage: Int
  @Binding private var pageCount: Int
  @State private var document: PDFDocument?
  @State private var isFailed = false

  /// 서명된 주소처럼 바로 받을 수 있는 PDF 주소 (파일 주소도 된다)
  public init(
    url: URL,
    backgroundColor: Color = Asset.Colors.neutralWeak.color,
    currentPage: Binding<Int>,
    pageCount: Binding<Int>
  ) {
    self.source = .url(url)
    self.backgroundColor = backgroundColor
    self._currentPage = currentPage
    self._pageCount = pageCount
  }

  public init(
    data: Data,
    backgroundColor: Color = Asset.Colors.neutralWeak.color,
    currentPage: Binding<Int>,
    pageCount: Binding<Int>
  ) {
    self.source = .data(data)
    self.backgroundColor = backgroundColor
    self._currentPage = currentPage
    self._pageCount = pageCount
  }

  public var body: some View {
    ZStack {
      backgroundColor

      if let document {
        GeometryReader { proxy in
          MercuryPDFKitView(
            document: document,
            backgroundColor: backgroundColor,
            containerWidth: proxy.size.width,
            currentPage: $currentPage,
            pageCount: $pageCount
          )
        }
      } else if isFailed {
        Text(L10n.crewPdfLoadFailed)
          .fonts(.bodySmallMedium)
          .foregroundStyle(Asset.Colors.neutralSubtler.color)
      } else {
        ProgressView()
      }
    }
    .task(id: sourceID) {
      await load()
    }
  }

  // MARK: - private method

  private var sourceID: String {
    switch source {
    case .url(let url): url.absoluteString
    case .data(let data): "data-\(data.count)"
    }
  }

  private func load() async {
    isFailed = false
    do {
      let data: Data
      switch source {
      case .url(let url):
        (data, _) = try await URLSession.shared.data(from: url)
      case .data(let value):
        data = value
      }
      guard let document = PDFDocument(data: data) else {
        isFailed = true
        return
      }
      self.document = document
    } catch {
      guard !(error is CancellationError) else { return }
      isFailed = true
    }
  }
}
