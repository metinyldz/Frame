//
//  OnboardingPageItem.swift
//  Frame
//
//  Created by Metin Yıldız on 19.11.2026.
//

import SwiftUI

struct OnboardingPageItem: Identifiable {
    let id: Int
    let title: LocalizedStringKey
    let subtitle: LocalizedStringKey
    let englishImage: ImageResource
    let turkishImage: ImageResource
    let imageAccessibilityLabel: LocalizedStringKey

    static let defaultPages: [OnboardingPageItem] = [
        OnboardingPageItem(
            id: 0,
            title: "onboarding.discover.title",
            subtitle: "onboarding.discover.subtitle",
            englishImage: .onboardingDiscoverEN,
            turkishImage: .onboardingDiscoverTR,
            imageAccessibilityLabel: "onboarding.discover.image.accessibility"
        ),
        OnboardingPageItem(
            id: 1,
            title: "onboarding.favorites.title",
            subtitle: "onboarding.favorites.subtitle",
            englishImage: .onboardingFavoritesHeroEN,
            turkishImage: .onboardingFavoritesHeroTR,
            imageAccessibilityLabel: "onboarding.favorites.image.accessibility"
        )
    ]
}
