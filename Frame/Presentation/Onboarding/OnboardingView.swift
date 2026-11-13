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
                    portraitLayout(screenHeight: geo.size.height)
                }
            }
        }
    }

    // MARK: - Layouts

    private func portraitLayout(screenHeight: CGFloat) -> some View {
        VStack(spacing: .zero) {
            onboardingImage
                .aspectRatio(contentMode: .fill)
                .frame(maxWidth: 402)
                .frame(maxHeight: min(580, screenHeight * 0.5))

            textContent(alignment: .leading)
                .padding(.top, Constants.Spacing.lg)
                .padding(.horizontal, Constants.Spacing.lg)

            Spacer()

            continueButton
                .padding(.horizontal, Constants.Spacing.lg)
                .padding(.bottom, Constants.Spacing.lg)
        }
        .frame(maxWidth: .infinity)
    }

    private var landscapeLayout: some View {
        HStack(spacing: .zero) {
            onboardingImage
                .aspectRatio(contentMode: .fit)
                .frame(maxWidth: .infinity, maxHeight: .infinity)

            VStack(spacing: .zero) {
                Spacer()

                textContent(alignment: .center)

                Spacer()

                continueButton
                    .padding(.bottom, Constants.Spacing.lg)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .padding(.horizontal, Constants.Spacing.lg)
        }
    }

    // MARK: - Subviews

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

    private var continueButton: some View {
        PrimaryActionButton(title: "continue", radius: Constants.CornerRadius.card) {
            shouldOnboardingAppear = false
        }
        .accessibilityHint("onboarding.continue.accessibility.hint")
    }
}

#Preview {
    OnboardingView(shouldOnboardingAppear: .constant(true))
}
