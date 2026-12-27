//
//  UndecidedView.swift
//  Frame
//
//  Created by Metin Yıldız on 26.11.2026.
//

import SwiftUI

struct UndecidedView: View {
    private enum Layout {
        static let moodColumnCount = 2
        static let moodGridSpacing: CGFloat = Constants.Spacing.sm
        static let selectionAnimationDuration: Double = 0.2
    }

    @State private var selectedContentType: UndecidedContentType = .movie
    @State private var selectedMood: UndecidedMood? = nil

    private var moodColumns: [GridItem] {
        Array(
            repeating: GridItem(.flexible(), spacing: Layout.moodGridSpacing),
            count: Layout.moodColumnCount
        )
    }

    var body: some View {
        VStack(spacing: .zero) {
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: .zero) {
                    Text("undecided.headline.title")
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .font(AppFont.heading5Heavy.font)
                        .foregroundStyle(AppColor.text.textPrimary)

                    Text("undecided.headline.subtitle")
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .font(AppFont.heading12.font)
                        .foregroundStyle(AppColor.text.textSecondary)
                        .lineLimit(2)
                        .padding(.top, Constants.Spacing.xs)

                    Text("undecided.contentType.title")
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .font(AppFont.caption.font)
                        .foregroundStyle(AppColor.text.textSecondary)
                        .lineLimit(1)
                        .padding(.top, Constants.Spacing.lg)

                    picker
                        .padding(.top, Constants.Spacing.xs)

                    Text("undecided.mood.title")
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .font(AppFont.caption.font)
                        .foregroundStyle(AppColor.text.textSecondary)
                        .lineLimit(1)
                        .padding(.top, Constants.Spacing.lg)

                    moodGrid
                        .padding(.top, Constants.Spacing.xs)
                }
                .padding(.top, Constants.Spacing.sm)
                .padding(.horizontal, Constants.Spacing.screenHorizontal)
                .padding(.bottom, Constants.Spacing.lg)
            }
            .scrollIfNeeded()

            recommendButton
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

    private var recommendButton: some View {
        PrimaryActionButton(
            title: "undecided.recommend.title",
            icon: AppIcon.icons.sparkles,
            radius: Constants.CornerRadius.card
        ) {
            // TODO: Handle recommendation action
        }
    }

    private var picker: some View {
        Picker(selection: $selectedContentType) {
            ForEach(UndecidedContentType.allCases) { type in
                Text(type.title).tag(type)
            }
        } label: {
            Text("undecided.contentType.title")
        }
        .pickerStyle(.segmented)
    }

    private var moodGrid: some View {
        LazyVGrid(columns: moodColumns, spacing: Layout.moodGridSpacing) {
            ForEach(UndecidedMood.allCases) { mood in
                UndecidedMoodCard(
                    mood: mood,
                    isSelected: selectedMood == mood
                ) {
                    withAnimation(.easeInOut(duration: Layout.selectionAnimationDuration)) {
                        selectedMood = (selectedMood == mood) ? nil : mood
                    }
                }
            }
        }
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
