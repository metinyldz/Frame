//
//  OnboardingView.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import SwiftUI

struct OnboardingView: View {
    @Binding var shouldOnboardingAppear: Bool
    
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
                .clipped()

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
        Image("onboardingDiscoverTR")
            .resizable()
    }

    private func textContent(alignment: TextAlignment) -> some View {
        let frameAlignment: Alignment = (alignment == .center) ? .center : .leading

        return VStack(spacing: Constants.Spacing.lg) {
            Text("Bir kare, bin hikâye.")
                .font(.system(size: 34))
                .fontWeight(.bold)
                .multilineTextAlignment(alignment)
                .frame(maxWidth: .infinity, alignment: frameAlignment)
                .foregroundStyle(AppColor.text.textPrimary)

            Text("Film, dizi ve oyuncuların dünyasına tek dokunuşla gir.")
                .font(.system(size: 17))
                .fontWeight(.regular)
                .multilineTextAlignment(alignment)
                .frame(maxWidth: .infinity, alignment: frameAlignment)
                .foregroundStyle(AppColor.text.textPrimary)
        }
    }

    private var continueButton: some View {
        PrimaryActionButton(title: "Continue", radius: Constants.CornerRadius.card) {
            shouldOnboardingAppear = false
        }
    }
}

#Preview {
    OnboardingView(shouldOnboardingAppear: .constant(true))
}
