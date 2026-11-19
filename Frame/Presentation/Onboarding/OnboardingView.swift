//
//  OnboardingView.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import SwiftUI

struct OnboardingView: View {
    @Binding var shouldOnboardingAppear: Bool
    @Environment(\.locale) private var locale
    @State private var scrollContentHeight: CGFloat = .zero
    @State private var currentPage: Int? = 0
    
    private let pages: Int = 2
    
    /// Picks the localized onboarding artwork for the current app language (Turkish → TR, otherwise EN).
    private var onboardingImageName: String {
        locale.language.languageCode == .turkish ? "onboardingDiscoverTR" : "onboardingDiscoverEN"
    }
    
    var body: some View {
        ZStack {
            AppColor.backgrounds.background
                .ignoresSafeArea(.all)

            GeometryReader { geo in
                if geo.size.width > geo.size.height {
                    landscapeLayout
                } else {
                    portraitLayout(screenHeight: geo.size.height, screenWidth: geo.size.width)
                }
            }
        }
    }

    // MARK: - Layouts

    private func portraitLayout(screenHeight: CGFloat, screenWidth: CGFloat) -> some View {
        VStack(spacing: .zero) {
            ScrollView(.horizontal) {
                HStack(spacing: .zero) {
                    ForEach(0..<pages, id: \.self) { index in
                        onboardingPage(screenHeight: screenHeight)
                            .frame(width: screenWidth)
                            .id(index)
                    }
                }
                .scrollTargetLayout()
                .onGeometryChange(for: CGFloat.self) { geometry in
                    geometry.size.height
                } action: { newHeight in
                    scrollContentHeight = newHeight
                }
            }
            .scrollPosition(id: $currentPage)
            .scrollBounceBehavior(.basedOnSize, axes: .horizontal)
            .scrollIndicators(.hidden)
            .scrollTargetBehavior(.paging)
            .frame(maxHeight: scrollContentHeight > 0 ? scrollContentHeight : nil)

            Spacer()

            continueButton {
                // TODO: 2. sayfada butonun text'i değişmeli.
            }
            .padding(.horizontal, Constants.Spacing.lg)
            .padding(.bottom, Constants.Spacing.lg)
        }
        .frame(maxWidth: .infinity)
        .overlay(alignment: .topTrailing) {
            skipButton
        }
    }
    
    private var landscapeLayout: some View {
        HStack(spacing: .zero) {
            onboardingImage
                .aspectRatio(contentMode: .fit)
                .frame(maxWidth: .infinity, maxHeight: .infinity)

            VStack(spacing: .zero) {
                Spacer()
                
                pageIndicator
                    .padding(Constants.Spacing.sm)

                textContent(alignment: .center)

                Spacer()

                continueButton {
                    // TODO: 2. sayfada butonun text'i değişmeli. "shouldOnboardingAppear = false" ekle 2. sayfaya
                }
                .padding(.bottom, Constants.Spacing.lg)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .padding(.horizontal, Constants.Spacing.lg)
        }
    }

    // MARK: - Subviews
    
    private func onboardingPage(screenHeight: CGFloat) -> some View {
        VStack(spacing: .zero) {
            onboardingImage
                .aspectRatio(contentMode: .fill)
                .frame(maxWidth: 402)
                .frame(height: screenHeight * 0.6)
            Group {
                pageIndicator
                    .frame(maxWidth: .infinity, alignment: .leading)
                
                textContent(alignment: .leading)
                    .padding(.top, Constants.Spacing.lg)
            }
            .padding(.horizontal, Constants.Spacing.lg)
        }
    }

    private var onboardingImage: some View {
        Image(onboardingImageName)
            .resizable()
            .accessibilityLabel("onboarding.discover.image.accessibility")
    }

    private func textContent(alignment: TextAlignment) -> some View {
        let frameAlignment: Alignment = (alignment == .center) ? .center : .leading

        return VStack(spacing: Constants.Spacing.lg) {
            Text("onboarding.discover.title")
                .font(.system(size: 34))
                .fontWeight(.bold)
                .multilineTextAlignment(alignment)
                .frame(maxWidth: .infinity, alignment: frameAlignment)
                .foregroundStyle(AppColor.text.textPrimary)

            Text("onboarding.discover.subtitle")
                .font(.system(size: 17))
                .fontWeight(.regular)
                .multilineTextAlignment(alignment)
                .frame(maxWidth: .infinity, alignment: frameAlignment)
                .foregroundStyle(AppColor.text.textPrimary)
        }
    }

    private func continueButton(completion: @escaping () -> Void) -> some View {
        PrimaryActionButton(title: "continue", radius: Constants.CornerRadius.card) {
            completion()
        }
        .accessibilityHint("onboarding.continue.accessibility.hint")
    }
    
    private var skipButton: some View {
        Button {
            shouldOnboardingAppear = false
        } label: {
            Text("onboarding.skip.title")
                .font(.system(size: 15))
                .fontWeight(.semibold)
                .foregroundStyle(AppColor.text.textPrimary)
                .padding(10)
                .background(.ultraThinMaterial)
                .clipShape(.capsule)
                .padding(.top, Constants.Spacing.lg)
                .padding(.trailing, Constants.Spacing.lg)
        }
        .accessibilityHint("onboarding.skip.accessibility.hint")
    }

    private var pageIndicator: some View {
        // TODO: page indicator buraya gelecek.
        HStack(spacing: Constants.Spacing.xxs) {
            Capsule()
                .frame(width: 22, height: 8)
                .foregroundStyle(AppColor.accent.accent)

            Capsule()
                .frame(width: 8, height: 8)
                .foregroundStyle(AppColor.text.textSecondary.opacity(0.35))
        }
    }
}

#Preview {
    OnboardingView(shouldOnboardingAppear: .constant(true))
}
