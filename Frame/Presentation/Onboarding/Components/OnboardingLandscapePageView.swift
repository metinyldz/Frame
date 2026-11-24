//
//  OnboardingLandscapePageView.swift
//  Frame
//
//  Created by Metin Yıldız on 24.11.2026.
//

import SwiftUI

struct OnboardingLandscapePageView: View {
    let page: OnboardingPageItem
    let indicatorReservedHeight: CGFloat
    let buttonReservedHeight: CGFloat
    let maxTextHeight: CGFloat
    var onTextHeightChange: (CGFloat) -> Void = { _ in }

    var body: some View {
        HStack(spacing: .zero) {
            OnboardingImageView(
                englishImage: page.englishImage,
                turkishImage: page.turkishImage,
                accessibilityLabel: page.imageAccessibilityLabel,
                contentMode: .fit
            )
            .frame(maxWidth: .infinity, maxHeight: .infinity)

            VStack(spacing: .zero) {
                Spacer(minLength: .zero)

                Color.clear
                    .frame(height: indicatorReservedHeight)

                OnboardingTextContentView(
                    title: page.title,
                    subtitle: page.subtitle,
                    alignment: .center
                )
                .onGeometryChange(for: CGFloat.self) { proxy in
                    proxy.size.height
                } action: { newHeight in
                    onTextHeightChange(newHeight)
                }
                .frame(
                    height: maxTextHeight > .zero ? maxTextHeight : nil,
                    alignment: .top
                )

                Spacer(minLength: .zero)

                Color.clear
                    .frame(height: buttonReservedHeight)
            }
            .padding(.horizontal, Constants.Spacing.lg)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
    }
}

#Preview {
    OnboardingLandscapePageView(
        page: OnboardingPageItem.defaultPages[0],
        indicatorReservedHeight: OnboardingPageIndicatorView.height + (Constants.Spacing.sm * 2),
        buttonReservedHeight: Constants.Size.buttonHeight + Constants.Spacing.lg,
        maxTextHeight: .zero
    )
    .frame(width: Constants.Size.screenHeight, height: Constants.Size.screenWidth)
    .background(AppColor.backgrounds.background)
}
