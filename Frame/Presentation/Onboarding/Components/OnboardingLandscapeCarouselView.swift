//
//  OnboardingLandscapeCarouselView.swift
//  Frame
//
//  Created by Metin Yıldız on 24.11.2026.
//

import SwiftUI

struct OnboardingLandscapeCarouselView: View {
    let size: CGSize
    let indicatorReservedHeight: CGFloat
    let buttonReservedHeight: CGFloat
    let pages: [OnboardingPageItem]
    @Binding var currentPage: Int?
    @Binding var maxTextHeight: CGFloat

    @State private var pageTextHeights: [Int: CGFloat] = [:]

    var body: some View {
        ScrollView(.horizontal) {
            HStack(spacing: .zero) {
                ForEach(pages) { page in
                    OnboardingLandscapePageView(
                        page: page,
                        indicatorReservedHeight: indicatorReservedHeight,
                        buttonReservedHeight: buttonReservedHeight,
                        maxTextHeight: maxTextHeight
                    ) { newHeight in
                        updateTextHeight(newHeight, for: page.id)
                    }
                    .frame(width: size.width, height: size.height)
                    .id(page.id)
                }
            }
            .scrollTargetLayout()
        }
        .scrollPosition(id: $currentPage)
        .scrollBounceBehavior(.basedOnSize, axes: .horizontal)
        .scrollIndicators(.hidden)
        .scrollTargetBehavior(.paging)
    }

    private func updateTextHeight(_ newHeight: CGFloat, for pageID: Int) {
        guard newHeight > .zero, pageTextHeights[pageID] != newHeight else { return }
        pageTextHeights[pageID] = newHeight

        let calculatedMax = pageTextHeights.values.max() ?? .zero
        if maxTextHeight != calculatedMax {
            maxTextHeight = calculatedMax
        }
    }
}

#Preview {
    OnboardingLandscapeCarouselView(
        size: CGSize(
            width: Constants.Size.screenHeight,
            height: Constants.Size.screenWidth
        ),
        indicatorReservedHeight: OnboardingPageIndicatorView.height + (Constants.Spacing.sm * 2),
        buttonReservedHeight: Constants.Size.buttonHeight + Constants.Spacing.lg,
        pages: OnboardingPageItem.defaultPages,
        currentPage: .constant(0),
        maxTextHeight: .constant(.zero)
    )
    .background(AppColor.backgrounds.background)
}
