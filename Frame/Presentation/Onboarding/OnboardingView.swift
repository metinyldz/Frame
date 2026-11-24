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
    }

    private func landscapeLayout(size: CGSize) -> some View {
        ScrollView(.horizontal) {
            HStack(spacing: .zero) {
                ForEach(pages) { page in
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

                            OnboardingPageIndicatorView(
                                pageCount: pages.count,
                                currentPage: currentPage
                            )
                            .padding(Constants.Spacing.sm)

                            OnboardingTextContentView(
                                title: page.title,
                                subtitle: page.subtitle,
                                alignment: .center
                            )

                            Spacer(minLength: .zero)

                            Color.clear
                                .frame(height: Constants.Size.buttonHeight + Constants.Spacing.lg)
                        }
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .padding(.horizontal, Constants.Spacing.lg)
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
