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
        VStack(spacing: .zero) {
            Image("onboardingDiscoverTR")
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(maxWidth: .infinity)
                .ignoresSafeArea(edges: .top)
            Group {
                Spacer()
                
                Text("Bir kare, bin hikâye.")
                    .font(.system(size: 34))
                    .fontWeight(.bold)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .foregroundStyle(AppColor.text.textPrimary)
                
                Text("Film, dizi ve oyuncuların dünyasına tek dokunuşla gir.")
                    .font(.system(size: 17))
                    .fontWeight(.regular)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .foregroundStyle(AppColor.text.textPrimary)
                    .padding(.bottom, 93)
                
                PrimaryActionButton(title: "continue", radius: Constants.CornerRadius.card) {
                    shouldOnboardingAppear = false
                }
                .padding(.bottom, Constants.Spacing.lg)
            }
            .padding(.horizontal, Constants.Spacing.lg)
        }
    }
}

#Preview {
    OnboardingView(shouldOnboardingAppear: .constant(true))
}
