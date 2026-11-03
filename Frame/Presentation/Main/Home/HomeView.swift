//
//  HomeView.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import SwiftUI

struct HomeView: View {
    @Environment(NavigationState.self) private var navigationState

    var body: some View {
        VStack {
            Text("tab.home")
            Button("Go To Content Detail") {
                navigationState.navigate(tab: .home, to: .contentDetail)
            }
            Button("Go To Cast Detail") {
                navigationState.navigate(tab: .home, to: .castDetail)
            }
        }
    }
}

#Preview {
    HomeView()
        .environment(NavigationState())
}
