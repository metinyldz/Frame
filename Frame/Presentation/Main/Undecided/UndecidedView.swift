//
//  UndecidedView.swift
//  Frame
//
//  Created by Metin Yıldız on 26.11.2026.
//

import SwiftUI

struct UndecidedView: View {
    @Environment(NavigationState.self) private var navigationState

    var body: some View {
        VStack {
            Text("tab.undecided")
            Button("home.goToContentDetail.title") {
                navigationState.navigate(tab: .undecided, to: .contentDetail(title: "2026", items: "2 sa 18 dk"))
            }
            .accessibilityHint("home.goToContentDetail.accessibility.hint")
            Button("home.goToCastDetail.title") {
                navigationState.navigate(tab: .undecided, to: .castDetail())
            }
            .accessibilityHint("home.goToCastDetail.accessibility.hint")
        }
    }
}

#Preview {
    UndecidedView()
        .environment(NavigationState())
}
