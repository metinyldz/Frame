//
//  OnboardingView.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import SwiftUI

struct OnboardingView: View {
    private enum Layout {
        static let portraitImageHeightRatio: CGFloat = 0.6
        static let landscapeIndicatorPadding: CGFloat = Constants.Spacing.sm
        static let landscapeIndicatorReservedHeight: CGFloat =
            OnboardingPageIndicatorView.height + (landscapeIndicatorPadding * 2)
        static let landscapeButtonReservedHeight: CGFloat =
            Constants.Size.buttonHeight + Constants.Spacing.lg
    }

    // MARK: - Properties

    @Binding var shouldOnboardingAppear: Bool
    @State private var currentPage: Int? = 0
    @State private var landscapeMaxTextHeight: CGFloat = .zero

    private let pages: [OnboardingPageItem] = OnboardingPageItem.defaultPages

    private var activePageIndex: Int {
        let index = currentPage ?? .zero
        return min(max(index, .zero), max(pages.count - 1, .zero))
    }

    private var isLastPage: Bool {
        activePageIndex >= pages.count - 1
    }

    // MARK: - Body

    var body: some View {
        GeometryReader { geometry in
            if geometry.size.width > geometry.size.height {
                landscapeLayout(size: geometry.size)
            } else {
                portraitLayout(size: geometry.size)
            }
        }
        .overlay(alignment: .topTrailing) {
            if !isLastPage {
                OnboardingSkipButton(action: dismissOnboarding)
                    .padding(.top, Constants.Spacing.lg)
                    .padding(.trailing, Constants.Spacing.lg)
                    .transition(.opacity)
            }
        }
        .animation(.easeInOut, value: isLastPage)
        .background(
            AppColor.backgrounds.background
                .ignoresSafeArea()
        )
    }

    // MARK: - Layouts

    private func portraitLayout(size: CGSize) -> some View {
        let imageHeight = size.height * Layout.portraitImageHeightRatio

        return VStack(spacing: .zero) {
            OnboardingCarouselView(
                pageWidth: size.width,
                imageHeight: imageHeight,
                pages: pages,
                currentPage: $currentPage
            )
            .overlay(alignment: .topLeading) {
                OnboardingPageIndicatorView(
                    pageCount: pages.count,
                    currentPage: activePageIndex
                )
                .padding(.top, imageHeight)
                .padding(.leading, Constants.Spacing.lg)
                .allowsHitTesting(false)
            }

            Spacer(minLength: .zero)

            OnboardingContinueButton(
                isLastPage: isLastPage,
                action: handleContinueTap
            )
            .padding(.horizontal, Constants.Spacing.lg)
            .padding(.bottom, Constants.Spacing.lg)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    private func landscapeLayout(size: CGSize) -> some View {
        OnboardingLandscapeCarouselView(
            size: size,
            indicatorReservedHeight: Layout.landscapeIndicatorReservedHeight,
            buttonReservedHeight: Layout.landscapeButtonReservedHeight,
            pages: pages,
            currentPage: $currentPage,
            maxTextHeight: $landscapeMaxTextHeight
        )
        .overlay(alignment: .trailing) {
            VStack(spacing: .zero) {
                Spacer(minLength: .zero)

                OnboardingPageIndicatorView(
                    pageCount: pages.count,
                    currentPage: activePageIndex
                )
                .padding(Layout.landscapeIndicatorPadding)

                Color.clear
                    .frame(height: landscapeMaxTextHeight)

                Spacer(minLength: .zero)

                Color.clear
                    .frame(height: Layout.landscapeButtonReservedHeight)
            }
            .padding(.horizontal, Constants.Spacing.lg)
            .frame(width: size.width / 2, height: size.height)
            .allowsHitTesting(false)
        }
        .overlay(alignment: .bottomTrailing) {
            OnboardingContinueButton(
                isLastPage: isLastPage,
                action: handleContinueTap
            )
            .padding(.horizontal, Constants.Spacing.lg)
            .padding(.bottom, Constants.Spacing.lg)
            .frame(width: size.width / 2)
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
