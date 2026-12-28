//
//  UndecidedMoodSectionView.swift
//  Frame
//
//  Created by Metin Yıldız on 28.12.2026.
//

import SwiftUI

struct UndecidedMoodSectionView: View {
    private enum Layout {
        static let moodColumnCount = 2
        static let moodGridSpacing: CGFloat = Constants.Spacing.sm
        static let selectionAnimationDuration: Double = 0.2
    }

    @Binding var selectedMood: UndecidedMood?

    private var moodColumns: [GridItem] {
        Array(
            repeating: GridItem(.flexible(), spacing: Layout.moodGridSpacing),
            count: Layout.moodColumnCount
        )
    }

    var body: some View {
        VStack(alignment: .leading, spacing: .zero) {
            Text("undecided.mood.title")
                .frame(maxWidth: .infinity, alignment: .leading)
                .font(AppFont.caption.font)
                .foregroundStyle(AppColor.text.textSecondary)
                .lineLimit(1)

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
            .padding(.top, Constants.Spacing.xs)
        }
    }
}

#Preview {
    UndecidedMoodSectionView(selectedMood: .constant(.mystery))
        .padding(Constants.Spacing.screenHorizontal)
        .background(AppColor.backgrounds.background)
        .environment(\.locale, Locale(identifier: "tr"))
}
