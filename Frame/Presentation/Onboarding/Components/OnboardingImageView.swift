//
//  OnboardingImageView.swift
//  Frame
//
//  Created by Metin Yıldız on 19.11.2026.
//

import SwiftUI

struct OnboardingImageView: View {
    let contentMode: ContentMode

    @Environment(\.locale) private var locale

    /// Picks the localized onboarding artwork for the current app language (Turkish → TR, otherwise EN).
    private var onboardingImageResource: ImageResource {
        locale.language.languageCode == .turkish ? .onboardingDiscoverTR : .onboardingDiscoverEN
    }

    var body: some View {
        Image(onboardingImageResource)
            .resizable()
            .aspectRatio(contentMode: contentMode)
            .accessibilityLabel("onboarding.discover.image.accessibility")
    }
}

#Preview {
    OnboardingImageView(contentMode: .fit)
}
