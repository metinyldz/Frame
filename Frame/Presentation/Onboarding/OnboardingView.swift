//
//  OnboardingView.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import SwiftUI

struct OnboardingView: View {
    // MARK: - Constants

    private enum Layout {
        static let pageCount: Int = 2
    }

    // MARK: - Properties

    @Binding var shouldOnboardingAppear: Bool
    @State private var currentPage: Int? = 0

    // MARK: - Body

    var body: some View {
        GeometryReader { geometry in
            if geometry.size.width > geometry.size.height {
                landscapeLayout
            } else {
                portraitLayout(size: geometry.size)
            }
        }
        .background(
            AppColor.backgrounds.background
                .ignoresSafeArea()
        )
    }

    // MARK: - Layouts

    private func portraitLayout(size: CGSize) -> some View {
        VStack(spacing: .zero) {
            OnboardingCarouselView(
                size: size,
                pageCount: Layout.pageCount,
                currentPage: $currentPage
            )

            Spacer(minLength: .zero)

            OnboardingContinueButton(action: handleContinueTap)
                .padding(.horizontal, Constants.Spacing.lg)
                .padding(.bottom, Constants.Spacing.lg)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .overlay(alignment: .topTrailing) {
            OnboardingSkipButton(action: dismissOnboarding)
                .padding(.top, Constants.Spacing.lg)
                .padding(.trailing, Constants.Spacing.lg)
        }
    }

    private var landscapeLayout: some View {
        HStack(spacing: .zero) {
            OnboardingImageView(contentMode: .fit)
                .frame(maxWidth: .infinity, maxHeight: .infinity)

            VStack(spacing: .zero) {
                Spacer(minLength: .zero)

                OnboardingPageIndicatorView(
                    pageCount: Layout.pageCount,
                    currentPage: currentPage
                )
                .padding(Constants.Spacing.sm)

                OnboardingTextContentView(alignment: .center)

                Spacer(minLength: .zero)

                OnboardingContinueButton(action: handleContinueTap)
                    .padding(.bottom, Constants.Spacing.lg)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .padding(.horizontal, Constants.Spacing.lg)
        }
    }

    // MARK: - Actions

    private func handleContinueTap() {
        // TODO: 2. sayfada butonun text'i değişmeli. "shouldOnboardingAppear = false" ekle 2. sayfaya
    }

    private func dismissOnboarding() {
        shouldOnboardingAppear = false
    }
}

#Preview {
    OnboardingView(shouldOnboardingAppear: .constant(true))
}
