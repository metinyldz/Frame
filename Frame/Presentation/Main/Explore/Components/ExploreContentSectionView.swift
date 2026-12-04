//
//  ExploreContentSectionView.swift
//  Frame
//
//  Created by Metin Yıldız on 4.12.2026.
//

import SwiftUI

private enum Layout {
    static let seeAllSpacing: CGFloat = 2
    static let seeAllIconSize: CGFloat = 10
}

struct ExploreContentSectionView<Content: View>: View {
    let title: LocalizedStringKey
    let seeAllAccessibilityHint: LocalizedStringKey
    let onSeeAllTap: () -> Void
    @ViewBuilder let content: () -> Content

    var body: some View {
        VStack(spacing: .zero) {
            HStack(spacing: .zero) {
                Text(title)
                    .font(AppFont.title2.font)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .foregroundStyle(AppColor.text.textPrimary)
                    .accessibilityAddTraits(.isHeader)

                Spacer()

                Button(action: onSeeAllTap) {
                    HStack(spacing: Layout.seeAllSpacing) {
                        Text("explore.seeAll.title")
                            .font(AppFont.subheadline.font)
                            .foregroundStyle(AppColor.text.textSecondary)

                        Image(systemName: "chevron.right")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: Layout.seeAllIconSize, height: Layout.seeAllIconSize)
                            .foregroundStyle(AppColor.text.textSecondary)
                            .accessibilityHidden(true)
                    }
                }
                .accessibilityHint(seeAllAccessibilityHint)
            }
            .padding(.horizontal, Constants.Spacing.screenHorizontal)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: Constants.Spacing.sm) {
                    Spacer(minLength: Constants.Spacing.sm)

                    content()

                    Spacer(minLength: Constants.Spacing.sm)
                }
            }
            .padding(.top, Constants.Spacing.md)
        }
    }
}

#Preview {
    ExploreContentSectionView(
        title: "explore.trendingThisWeek.title",
        seeAllAccessibilityHint: "explore.trendingThisWeek.seeAll.accessibility.hint"
    ) {
        // Preview action
    } content: {
        ForEach(0..<5, id: \.self) { _ in
            ContentPosterCard(posterWidth: 168, title: "Son Fener", year: "2025")
        }
    }
}
