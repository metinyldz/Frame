//
//  OnboardingView.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import SwiftUI

struct OnboardingView: View {
    // MARK: - Properties

    @Binding var shouldOnboardingAppear: Bool
    @State private var currentPage: Int? = 0

    private let pages: [OnboardingPageItem] = OnboardingPageItem.defaultPages

    private var activePageIndex: Int {
        let index = currentPage ?? .zero
        return min(max(index, .zero), max(pages.count - 1, .zero))
    }

    private var activePage: OnboardingPageItem {
        pages[activePageIndex]
    }

    private var isLastPage: Bool {
        activePageIndex >= pages.count - 1
    }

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
                pages: pages,
                currentPage: $currentPage
            )

            Spacer(minLength: .zero)

            OnboardingContinueButton(
                isLastPage: isLastPage,
                action: handleContinueTap
            )
            .padding(.horizontal, Constants.Spacing.lg)
            .padding(.bottom, Constants.Spacing.lg)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .overlay(alignment: .topTrailing) {
            if !isLastPage {
                OnboardingSkipButton(action: dismissOnboarding)
                    .padding(.top, Constants.Spacing.lg)
                    .padding(.trailing, Constants.Spacing.lg)
                    .transition(.opacity)
            }
        }
        .animation(.easeInOut, value: isLastPage)
    }

    private var landscapeLayout: some View {
        HStack(spacing: .zero) {
            OnboardingImageView(
                englishImage: activePage.englishImage,
                turkishImage: activePage.turkishImage,
                accessibilityLabel: activePage.imageAccessibilityLabel,
                contentMode: .fit
            )
            .frame(maxWidth: .infinity, maxHeight: .infinity)

            VStack(spacing: .zero) {
                Spacer(minLength: .zero)

                OnboardingPageIndicatorView(
                    pageCount: pages.count,
                    currentPage: currentPage
                )
                .padding(Constants.Spacing.sm)

                OnboardingTextContentView(
                    title: activePage.title,
                    subtitle: activePage.subtitle,
                    alignment: .center
                )

                Spacer(minLength: .zero)

                OnboardingContinueButton(
                    isLastPage: isLastPage,
                    action: handleContinueTap
                )
                .padding(.bottom, Constants.Spacing.lg)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .padding(.horizontal, Constants.Spacing.lg)
        }
    }

    // MARK: - Actions

    private func handleContinueTap() {
        guard !isLastPage else {
            dismissOnboarding()
            return
        }

        withAnimation(.easeInOut) {
            currentPage = activePageIndex + 1
        }
    }

    private func dismissOnboarding() {
        shouldOnboardingAppear = false
    }
}

#Preview {
    OnboardingView(shouldOnboardingAppear: .constant(true))
}
