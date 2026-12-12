//
//  SampleReportPDF.swift
//  ReportSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import CoreGraphics
import CoreText
import Foundation

/// 샘플 보고서 PDF. 파일 서버가 없어 쪽마다 제목과 본문 자리(회색 줄)를 그려 만든다.
/// Feature 모듈은 UIKit 을 쓰지 않아 CoreGraphics, CoreText 로 그린다.
enum SampleReportPDF {
  /// A4 (pt)
  private static let pageRect = CGRect(x: 0, y: 0, width: 595, height: 842)
  private static let margin: CGFloat = 56
  private static let sectionTitles = ["실거래가 3년 비교", "주변 단지 시세", "상권과 학군 현장 체크", "권리 관계 확인", "적정 입찰가 제안"]

  static func data(title: String, pageCount: Int) -> Data {
    let data = NSMutableData()
    var mediaBox = pageRect
    guard let consumer = CGDataConsumer(data: data as CFMutableData),
          let context = CGContext(consumer: consumer, mediaBox: &mediaBox, nil) else { return Data() }
    let count = max(pageCount, 1)
    for page in 1...count {
      context.beginPDFPage(nil)
      drawPage(context, title: title, page: page)
      context.endPDFPage()
    }
    context.closePDF()
    return data as Data
  }

  /// 임시 폴더에 써서 파일 주소를 돌려준다 (뷰어는 주소로 받는다).
  static func fileURL(name: String, title: String, pageCount: Int) throws -> URL {
    let url = FileManager.default.temporaryDirectory.appendingPathComponent("\(name).pdf")
    try data(title: title, pageCount: pageCount).write(to: url, options: .atomic)
    return url
  }

  // MARK: - private method

  /// PDF 좌표는 왼쪽 아래가 원점이라 위에서부터 내려가며 그린다.
  private static func drawPage(_ context: CGContext, title: String, page: Int) {
    context.setFillColor(CGColor(red: 1, green: 1, blue: 1, alpha: 1))
    context.fill(pageRect)

    var top = pageRect.height - margin - 24
    let heading = page == 1 ? title : "\(page - 1). \(sectionTitles[(page - 2) % sectionTitles.count])"
    draw(heading, size: page == 1 ? 24 : 20, isBold: true, at: CGPoint(x: margin, y: top), in: context)
    top -= 40

    // 문단 3개를 회색 줄로 채운다. 줄 길이를 조금씩 달리해 글처럼 보이게 한다.
    let widths: [CGFloat] = [0.82, 0.96, 0.7, 0.9, 0.62]
    context.setFillColor(CGColor(red: 0.906, green: 0.929, blue: 0.941, alpha: 1))
    for paragraph in 0..<3 {
      for line in 0..<5 {
        let width = (pageRect.width - margin * 2) * widths[(line + paragraph + page) % widths.count]
        let bar = CGRect(x: margin, y: top - 10, width: width, height: 10)
        context.addPath(CGPath(roundedRect: bar, cornerWidth: 5, cornerHeight: 5, transform: nil))
        context.fillPath()
        top -= 26
      }
      top -= 30
    }
  }

  private static func draw(_ text: String, size: CGFloat, isBold: Bool, at point: CGPoint, in context: CGContext) {
    let font = CTFontCreateWithName((isBold ? "AppleSDGothicNeo-Bold" : "AppleSDGothicNeo-Regular") as CFString, size, nil)
    let attributes: [NSAttributedString.Key: Any] = [
      NSAttributedString.Key(kCTFontAttributeName as String): font,
      NSAttributedString.Key(kCTForegroundColorAttributeName as String): CGColor(red: 0.208, green: 0.235, blue: 0.247, alpha: 1)
    ]
    let line = CTLineCreateWithAttributedString(NSAttributedString(string: text, attributes: attributes))
    context.textPosition = point
    CTLineDraw(line, context)
  }
}
