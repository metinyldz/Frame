//
//  SearchView.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import SwiftUI

struct SearchView: View {
    @Environment(NavigationState.self) private var navigationState

    var body: some View {
        VStack {
            Text("tab.search")
            Button("home.goToContentDetail.title") {
                navigationState.navigate(tab: .search, to: .contentDetail)
            }
            .accessibilityHint("home.goToContentDetail.accessibility.hint")
            Button("home.goToCastDetail.title") {
                navigationState.navigate(tab: .search, to: .castDetail)
            }
            .accessibilityHint("home.goToCastDetail.accessibility.hint")
        }
    }
}

#Preview {
    SearchView()
        .environment(NavigationState())
}
