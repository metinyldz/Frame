//
//  RootView.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import SwiftUI

struct RootView: View {
    @State private var shouldOnboardingAppear: Bool = true
    
    var body: some View {
        if shouldOnboardingAppear {
            OnboardingView(shouldOnboardingAppear: $shouldOnboardingAppear)
        } else {
            MainTabView()
        }
    }
}
