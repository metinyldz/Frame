//
//  FrameApp.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import SwiftUI
import UIKit

@main
struct FrameApp: App {
    @State private var navigationState = NavigationState()

    init() {
        UISegmentedControl.appearance().selectedSegmentTintColor = UIColor(
            light: UIColor(red: 1.0, green: 1.0, blue: 1.0, alpha: 1.0),
            dark: UIColor(red: 0x3A / 255.0, green: 0x3D / 255.0, blue: 0x45 / 255.0, alpha: 1.0)
        )
    }

    var body: some Scene {
        WindowGroup {
            RootView()
                .environment(navigationState)
        }
    }
}
