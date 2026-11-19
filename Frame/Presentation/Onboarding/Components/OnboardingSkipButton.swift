//
//  OnboardingSkipButton.swift
//  Frame
//
//  Created by Metin Yıldız on 19.11.2026.
//

import SwiftUI

struct OnboardingSkipButton: View {
    private enum Layout {
        static let contentPadding: CGFloat = 10
    }

    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text("onboarding.skip.title")
                .font(AppFont.subheadline.font)
                .fontWeight(.semibold)
                .foregroundStyle(AppColor.text.textPrimary)
                .padding(Layout.contentPadding)
                .background(.ultraThinMaterial, in: .capsule)
        }
        .accessibilityHint("onboarding.skip.accessibility.hint")
    }
}

#Preview {
    OnboardingSkipButton { }
        .padding()
        .background(AppColor.backgrounds.background)
}
