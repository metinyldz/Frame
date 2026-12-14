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
        case .contentDetail(let title, let durations):
            ContentDetailView(year: title, duration: durations)
                .toolbarVisibility(.hidden, for: .tabBar)
        case .castDetail(let id, let name):
            CastDetailView(personId: id, personName: name)
                .toolbarVisibility(.hidden, for: .tabBar)
        case .contentList(let title, let items):
            ContentListView(title: title, items: items)
                .toolbarVisibility(.hidden, for: .tabBar)
        }
    }
}
