//
//  OnboardingContinueButton.swift
//  Frame
//
//  Created by Metin Yıldız on 19.11.2026.
//

import SwiftUI

struct OnboardingContinueButton: View {
    let isLastPage: Bool
    let action: () -> Void

    private var titleKey: String {
        isLastPage ? "onboarding.startExploring.title" : "continue"
    }

    private var accessibilityHintKey: LocalizedStringKey {
        isLastPage
            ? "onboarding.startExploring.accessibility.hint"
            : "onboarding.continue.accessibility.hint"
    }

    var body: some View {
        PrimaryActionButton(
            title: titleKey,
            radius: Constants.CornerRadius.card,
            action: action
        )
        .accessibilityHint(accessibilityHintKey)
    }
}

#Preview {
    OnboardingContinueButton(isLastPage: false) { }
        .padding()
        .background(AppColor.backgrounds.background)
}
