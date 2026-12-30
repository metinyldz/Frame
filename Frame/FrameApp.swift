//
//  FrameApp.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import SwiftUI

@main
struct FrameApp: App {
    @State private var navigationState = NavigationState()
    
    var body: some Scene {
        WindowGroup {
            RootView()
                .environment(navigationState)
                .preferredColorScheme(.light)
        }
    }
}
