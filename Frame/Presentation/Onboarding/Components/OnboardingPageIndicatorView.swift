//
//  OnboardingPageIndicatorView.swift
//  Frame
//
//  Created by Metin Yıldız on 19.11.2026.
//

import SwiftUI

struct OnboardingPageIndicatorView: View {
    private enum Layout {
        static let activeWidth: CGFloat = 22
        static let indicatorSize: CGFloat = 8
        static let inactiveOpacity: Double = 0.35
    }

    let pageCount: Int
    let currentPage: Int?

    var body: some View {
        // TODO: page indicator buraya gelecek. - Onboarding
        HStack(spacing: Constants.Spacing.xxs) {
            ForEach(0..<pageCount, id: \.self) { index in
                let isSelected = (currentPage ?? .zero) == index

                Capsule()
                    .frame(
                        width: isSelected ? Layout.activeWidth : Layout.indicatorSize,
                        height: Layout.indicatorSize
                    )
                    .foregroundStyle(
                        isSelected
                            ? AppColor.accent.accent
                            : AppColor.text.textSecondary.opacity(Layout.inactiveOpacity)
                    )
            }
        }
        .animation(.easeInOut, value: currentPage)
    }
}

#Preview {
    OnboardingPageIndicatorView(pageCount: 2, currentPage: 0)
        .padding()
        .background(AppColor.backgrounds.background)
}
