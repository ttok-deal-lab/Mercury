//
//  SampleCatalogView.swift
//  ReportSampleApp
//
//  Created by 최수훈 on 12/4/26.
//

import SwiftUI

/// 샘플 앱 첫 화면. 서버 없이 볼 수 있는 화면과 상태를 모아 둔다.
struct SampleCatalogView: View {

  let onSelect: (SampleCatalogEntry) -> Void

  var body: some View {
    List {
      ForEach(SampleCatalogEntry.sections, id: \.title) { section in
        Section(section.title) {
          ForEach(section.entries) { entry in
            Button {
              onSelect(entry)
            } label: {
              VStack(alignment: .leading, spacing: 2) {
                Text(entry.title)
                  .foregroundStyle(.primary)
                Text(entry.id)
                  .font(.caption)
                  .foregroundStyle(.secondary)
              }
            }
          }
        }
      }
    }
    .navigationTitle("임장크루 샘플")
    .navigationBarTitleDisplayMode(.inline)
  }
}
