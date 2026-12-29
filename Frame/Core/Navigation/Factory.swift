//
//  Factory.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import SwiftUI

@MainActor
class Factory {
    func make(route: Route) -> some View {
        destination(for: route)
    }

    @ViewBuilder
    private func destination(for route: Route) -> some View {
        switch route {
        case .contentDetail:
            ContentDetailView()
                .toolbarVisibility(.hidden, for: .tabBar)
        case .castDetail:
            CastDetailView()
                .toolbarVisibility(.hidden, for: .tabBar)
        case .contentList(let title, let items):
            ContentListView(
                title: title,
                items: items ?? ContentListItem.mockItems,
                backgroundColor: AppColor.backgrounds.surface
            )
            .toolbarVisibility(.hidden, for: .tabBar)
        case .suggestion:
            SuggestionView()
                .toolbarVisibility(.hidden, for: .tabBar)
        }
    }
}
