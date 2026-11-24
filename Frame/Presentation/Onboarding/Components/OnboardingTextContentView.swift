//
//  OnboardingTextContentView.swift
//  Frame
//
//  Created by Metin Yıldız on 19.11.2026.
//

import SwiftUI

struct OnboardingTextContentView: View {
    let title: LocalizedStringKey
    let subtitle: LocalizedStringKey
    let alignment: TextAlignment

    private var isCentered: Bool {
        alignment == .center
    }

    var body: some View {
        VStack(
            alignment: isCentered ? .center : .leading,
            spacing: Constants.Spacing.lg
        ) {
            Text(title)
                .font(AppFont.largeTitle.font)

            Text(subtitle)
                .font(AppFont.body.font)
        }
        .multilineTextAlignment(alignment)
        .foregroundStyle(AppColor.text.textPrimary)
        .fixedSize(horizontal: false, vertical: true)
        .frame(maxWidth: .infinity, alignment: isCentered ? .center : .leading)
    }
}

#Preview {
    OnboardingTextContentView(
        title: "onboarding.discover.title",
        subtitle: "onboarding.discover.subtitle",
        alignment: .leading
    )
    .padding()
    .background(AppColor.backgrounds.background)
}
