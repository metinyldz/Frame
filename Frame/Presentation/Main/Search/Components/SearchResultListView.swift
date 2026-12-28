//
//  SearchResultListView.swift
//  Frame
//
//  Created by Metin Yıldız on 28.12.2026.
//

import SwiftUI

struct SearchResultListView: View {
    let results: [SearchResultItem]
    let onSelectItem: (SearchResultItem) -> Void

    var body: some View {
        List {
            Section {
                ForEach(results) { item in
                    Button {
                        onSelectItem(item)
                    } label: {
                        SearchResultRowView(item: item)
                            .contentShape(Rectangle())
                    }
                    .listRowBackground(AppColor.backgrounds.surface)
                }
            } header: {
                Text(verbatim: "\(results.count) sonuç")
                    .font(AppFont.caption.font)
                    .foregroundStyle(AppColor.text.textSecondary)
                    .textCase(nil)
            }
        }
        .listStyle(.insetGrouped)
        .scrollContentBackground(.hidden)
    }
}

#Preview {
    SearchResultListView(
        results: SearchViewModel().makeMockSearchResults()
    ) { _ in }
        .background(AppColor.backgrounds.background)
}
