//
//  OnboardingImageView.swift
//  Frame
//
//  Created by Metin Yıldız on 19.11.2026.
//

import SwiftUI

struct OnboardingImageView: View {
    let englishImage: ImageResource
    let turkishImage: ImageResource
    let accessibilityLabel: LocalizedStringKey
    let contentMode: ContentMode

    @Environment(\.locale) private var locale

    /// Picks the localized onboarding artwork for the current app language (Turkish → TR, otherwise EN).
    private var onboardingImageResource: ImageResource {
        locale.language.languageCode == .turkish ? turkishImage : englishImage
    }

    var body: some View {
        Image(onboardingImageResource)
            .resizable()
            .aspectRatio(contentMode: contentMode)
            .accessibilityLabel(accessibilityLabel)
    }
}

#Preview {
    OnboardingImageView(
        englishImage: .onboardingDiscoverEN,
        turkishImage: .onboardingDiscoverTR,
        accessibilityLabel: "onboarding.discover.image.accessibility",
        contentMode: .fit
    )
}
