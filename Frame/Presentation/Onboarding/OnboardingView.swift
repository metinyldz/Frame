//
//  OnboardingView.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import SwiftUI

struct OnboardingView: View {
    @Binding var shouldOnboardingAppear: Bool
    
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("OnboardingView")
            
            Button("Go To MainTabView") {
                shouldOnboardingAppear = false
            }
        }
        .padding()
    }
}

#Preview {
    OnboardingView(shouldOnboardingAppear: .constant(true))
}
