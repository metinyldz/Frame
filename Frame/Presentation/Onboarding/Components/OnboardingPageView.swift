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

    let screenHeight: CGFloat
    let pageCount: Int
    let currentPage: Int?

    var body: some View {
        VStack(spacing: .zero) {
            OnboardingImageView(contentMode: .fill)
                .frame(maxWidth: Layout.maxImageWidth)
                .frame(height: screenHeight * Layout.imageHeightRatio)

            VStack(alignment: .leading, spacing: Constants.Spacing.lg) {
                OnboardingPageIndicatorView(
                    pageCount: pageCount,
                    currentPage: currentPage
                )

                OnboardingTextContentView(alignment: .leading)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, Constants.Spacing.lg)
        }
    }
}

#Preview {
    OnboardingPageView(
        screenHeight: Constants.Size.screenHeight,
        pageCount: 2,
        currentPage: 0
    )
    .background(AppColor.backgrounds.background)
}
