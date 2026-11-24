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
        static let imageHeightRatio: CGFloat = 0.6
    }

    let page: OnboardingPageItem
    let screenHeight: CGFloat
    let pageCount: Int
    let currentPage: Int?

    var body: some View {
        VStack(spacing: .zero) {
            OnboardingImageView(
                englishImage: page.englishImage,
                turkishImage: page.turkishImage,
                accessibilityLabel: page.imageAccessibilityLabel,
                contentMode: .fill
            )
            .frame(maxWidth: Layout.maxImageWidth)
            .frame(height: screenHeight * Layout.imageHeightRatio)

            VStack(alignment: .leading, spacing: Constants.Spacing.lg) {
                OnboardingPageIndicatorView(
                    pageCount: pageCount,
                    currentPage: currentPage
                )

                OnboardingTextContentView(
                    title: page.title,
                    subtitle: page.subtitle,
                    alignment: .leading
                )
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, Constants.Spacing.lg)
        }
    }
}

#Preview {
    OnboardingPageView(
        page: OnboardingPageItem.defaultPages[0],
        screenHeight: Constants.Size.screenHeight,
        pageCount: OnboardingPageItem.defaultPages.count,
        currentPage: 0
    )
    .background(AppColor.backgrounds.background)
}
