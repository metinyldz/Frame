//
//  UndecidedView.swift
//  Frame
//
//  Created by Metin Yıldız on 26.11.2026.
//

import SwiftUI

struct UndecidedView: View {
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
                // TODO: Handle recommendation action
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
}

#Preview("TR") {
    NavigationStack {
        UndecidedView()
    }
    .environment(\.locale, Locale(identifier: "tr"))
}

#Preview("EN") {
    NavigationStack {
        UndecidedView()
    }
    .environment(\.locale, Locale(identifier: "en"))
}
