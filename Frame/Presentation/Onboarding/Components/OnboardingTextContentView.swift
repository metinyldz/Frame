//
//  OnboardingTextContentView.swift
//  Frame
//
//  Created by Metin Yıldız on 19.11.2026.
//

import SwiftUI

struct OnboardingTextContentView: View {
    let alignment: TextAlignment

    private var isCentered: Bool {
        alignment == .center
    }

    var body: some View {
        VStack(
            alignment: isCentered ? .center : .leading,
            spacing: Constants.Spacing.lg
        ) {
            Text("onboarding.discover.title")
                .font(AppFont.largeTitle.font)

            Text("onboarding.discover.subtitle")
                .font(AppFont.body.font)
        }
        .multilineTextAlignment(alignment)
        .foregroundStyle(AppColor.text.textPrimary)
        .frame(maxWidth: .infinity, alignment: isCentered ? .center : .leading)
    }
}

#Preview {
    OnboardingTextContentView(alignment: .leading)
        .padding()
        .background(AppColor.backgrounds.background)
}
