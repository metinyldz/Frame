//
//  OnboardingContinueButton.swift
//  Frame
//
//  Created by Metin Yıldız on 19.11.2026.
//

import SwiftUI

struct OnboardingContinueButton: View {
    let action: () -> Void

    var body: some View {
        // TODO: 2. sayfada butonun text'i değişmeli. - Onboarding
        PrimaryActionButton(
            title: "continue",
            radius: Constants.CornerRadius.card,
            action: action
        )
        .accessibilityHint("onboarding.continue.accessibility.hint")
    }
}

#Preview {
    OnboardingContinueButton { }
        .padding()
        .background(AppColor.backgrounds.background)
}
