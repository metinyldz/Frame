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
    let showsSeeAll: Bool
    let seeAllAccessibilityHint: LocalizedStringKey?
    let onSeeAllTap: (() -> Void)?
    @ViewBuilder let content: () -> Content

    init(
        title: LocalizedStringKey,
        showsSeeAll: Bool = true,
        seeAllAccessibilityHint: LocalizedStringKey? = nil,
        onSeeAllTap: (() -> Void)? = nil,
        @ViewBuilder content: @escaping () -> Content
    ) {
        self.title = title
        self.showsSeeAll = showsSeeAll
        self.seeAllAccessibilityHint = seeAllAccessibilityHint
        self.onSeeAllTap = onSeeAllTap
        self.content = content
    }

    var body: some View {
        VStack(spacing: .zero) {
            HStack(spacing: .zero) {
                Text(title)
                    .font(AppFont.heading9.font)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .foregroundStyle(AppColor.text.textPrimary)
                    .accessibilityAddTraits(.isHeader)

                if showsSeeAll, let onSeeAllTap {
                    Spacer()
                    seeAllButton(action: onSeeAllTap)
                }
            }
            .padding(.horizontal, Constants.Spacing.screenHorizontal)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: Constants.Spacing.sm) {
                    Spacer(minLength: Constants.Spacing.sm)

                    content()

                    Spacer(minLength: Constants.Spacing.sm)
                }
            }
            .scrollIfNeeded(.horizontal)
            .padding(.top, Constants.Spacing.md)
        }
    }

    @ViewBuilder
    private func seeAllButton(action: @escaping () -> Void) -> some View {
        let button = Button(action: action) {
            HStack(spacing: Layout.seeAllSpacing) {
                Text("explore.seeAll.title")
                    .font(AppFont.link.font)
                    .foregroundStyle(AppColor.text.textSecondary)

                Image(systemName: "chevron.right")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: Layout.seeAllIconSize, height: Layout.seeAllIconSize)
                    .foregroundStyle(AppColor.text.textSecondary)
                    .accessibilityHidden(true)
            }
        }

        if let seeAllAccessibilityHint {
            button.accessibilityHint(seeAllAccessibilityHint)
        } else {
            button
        }
    }
}

#Preview {
    VStack(spacing: Constants.Spacing.xxl) {
        ExploreContentSectionView(
            title: "explore.trendingThisWeek.title",
            seeAllAccessibilityHint: "explore.trendingThisWeek.seeAll.accessibility.hint"
        ) {
            // Preview action
        } content: {
            ForEach(0..<5, id: \.self) { _ in
                ContentPosterCard(
                    posterWidth: Constants.Size.featuredPosterWidth,
                    rate: "8,0",
                    title: "Son Fener",
                    year: "2025"
                )
            }
        }

        ExploreContentSectionView(
            title: "explore.popularActors.title",
            showsSeeAll: false
        ) {
            ForEach(0..<5, id: \.self) { _ in
                ContentPosterCard(
                    posterWidth: Constants.Size.posterWidth,
                    rate: "8,0",
                    title: "Kum Saati",
                    year: "2026"
                )
            }
        }
    }
}
