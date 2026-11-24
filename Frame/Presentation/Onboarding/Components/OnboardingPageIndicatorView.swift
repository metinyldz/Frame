//
//  OnboardingPageIndicatorView.swift
//  Frame
//
//  Created by Metin Yıldız on 19.11.2026.
//

import SwiftUI

struct OnboardingPageIndicatorView: View {
    static let height: CGFloat = 8

    private enum Layout {
        static let activeWidth: CGFloat = 22
        static let inactiveOpacity: Double = 0.35
    }

    let pageCount: Int
    let currentPage: Int

    var body: some View {
        HStack(spacing: Constants.Spacing.xxs) {
            ForEach(0..<pageCount, id: \.self) { index in
                let isSelected = currentPage == index

                Capsule()
                    .frame(
                        width: isSelected ? Layout.activeWidth : Self.height,
                        height: Self.height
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
