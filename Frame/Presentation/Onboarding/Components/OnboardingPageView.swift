//
//  OnboardingPageView.swift
//  Frame
//
//  Created by Metin Yıldız on 19.11.2026.
//

import SwiftUI

struct OnboardingPageView: View {
    private enum Layout {
        static let maxImageWidth: CGFloat = Constants.Size.screenWidth
        static let textTopSpacing: CGFloat = OnboardingPageIndicatorView.height + Constants.Spacing.lg
    }

    let page: OnboardingPageItem
    let imageHeight: CGFloat

    var body: some View {
        VStack(spacing: .zero) {
            OnboardingImageView(
                englishImage: page.englishImage,
                turkishImage: page.turkishImage,
                accessibilityLabel: page.imageAccessibilityLabel,
                contentMode: .fill
            )
            .frame(maxWidth: Layout.maxImageWidth)
            .frame(height: imageHeight)

            OnboardingTextContentView(
                title: page.title,
                subtitle: page.subtitle,
                alignment: .leading
            )
            .padding(.top, Layout.textTopSpacing)
            .padding(.horizontal, Constants.Spacing.lg)
        }
    }
}

#Preview {
    OnboardingPageView(
        page: OnboardingPageItem.defaultPages[0],
        imageHeight: Constants.Size.screenHeight * 0.6
    )
    .background(AppColor.backgrounds.background)
}
