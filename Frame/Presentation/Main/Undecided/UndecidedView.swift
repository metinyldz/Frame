//
//  UndecidedView.swift
//  Frame
//
//  Created by Metin Yıldız on 26.11.2026.
//

import SwiftUI

struct UndecidedView: View {
    @Environment(NavigationState.self) private var navigationState
    @State private var selectedContentType: UndecidedContentType = .movie
    @State private var selectedMood: UndecidedMood? = nil

    var body: some View {
        VStack(spacing: .zero) {
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: .zero) {
                    UndecidedHeadlineView()

                    UndecidedContentTypeSectionView(selectedContentType: $selectedContentType)
                        .padding(.top, Constants.Spacing.lg)

                    UndecidedMoodSectionView(selectedMood: $selectedMood)
                        .padding(.top, Constants.Spacing.lg)
                }
                .padding(.top, Constants.Spacing.sm)
                .padding(.horizontal, Constants.Spacing.screenHorizontal)
                .padding(.bottom, Constants.Spacing.lg)
            }
            .scrollIfNeeded()

            UndecidedRecommendButton {
                navigateToSuggestion()
            }
            .padding(.horizontal, Constants.Spacing.screenHorizontal)
            .padding(.top, Constants.Spacing.sm)
            .padding(.bottom, Constants.Spacing.md)
        }
        .background(
            AppColor.backgrounds.background
                .ignoresSafeArea()
        )
        .navigationTitle(MainTab.undecided.title)
        .navigationBarTitleDisplayMode(.large)
    }

    private func navigateToSuggestion() {
        navigationState.navigate(tab: .undecided, to: .suggestion)
    }
}

#Preview {
    NavigationStack {
        UndecidedView()
    }
    .environment(NavigationState())
}
