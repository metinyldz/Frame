//
//  SearchResultRowView.swift
//  Frame
//
//  Created by Metin Yıldız on 28.12.2026.
//

import SwiftUI

struct SearchResultRowView: View {
    private enum Layout {
        static let ratingStarSize: CGFloat = 14
        static let ratingTopSpacing: CGFloat = 2
        static let chevronSize: CGFloat = 12
        static let singleLineLimit: Int = 1
    }

    let item: SearchResultItem

    var body: some View {
        HStack(spacing: Constants.Spacing.md) {
            SearchResultThumbnailView(type: item.type)

            VStack(alignment: .leading, spacing: Constants.Spacing.xxs) {
                Text(verbatim: item.title)
                    .font(AppFont.heading12Semibold.font)
                    .foregroundStyle(AppColor.text.textPrimary)
                    .lineLimit(Layout.singleLineLimit)

                Text(verbatim: item.subtitle)
                    .font(AppFont.link.font)
                    .foregroundStyle(AppColor.text.textSecondary)
                    .lineLimit(Layout.singleLineLimit)

                if let rate = item.rate, !rate.isEmpty {
                    HStack(spacing: Constants.Spacing.xxs) {
                        AppIcon.icons.starFill
                            .renderingMode(.template)
                            .resizable()
                            .scaledToFit()
                            .frame(width: Layout.ratingStarSize, height: Layout.ratingStarSize)
                            .foregroundStyle(AppColor.accent.accent)
                            .accessibilityHidden(true)

                        Text(verbatim: rate)
                            .font(AppFont.linkBold.font)
                            .monospacedDigit()
                            .foregroundStyle(AppColor.text.textPrimary)
                    }
                    .padding(.top, Layout.ratingTopSpacing)
                }
            }
            .alignmentGuide(.listRowSeparatorLeading) { dimensions in
                dimensions[.leading]
            }

            Spacer(minLength: Constants.Spacing.xs)

            AppIcon.icons.chevronRight
                .renderingMode(.template)
                .resizable()
                .scaledToFit()
                .frame(width: Layout.chevronSize, height: Layout.chevronSize)
                .foregroundStyle(AppColor.text.textSecondary)
                .accessibilityHidden(true)
        }
        .padding(.vertical, Constants.Spacing.xxs)
    }
}

#Preview {
    VStack(spacing: Constants.Spacing.md) {
        SearchResultRowView(
            item: SearchResultItem(
                id: 0,
                type: .movie,
                title: "Son Fener",
                subtitle: "Film · 2025 · Gizem, Gerilim",
                rate: "7,9"
            )
        )
        SearchResultRowView(
            item: SearchResultItem(
                id: 2,
                type: .person,
                title: "Sonat Demir",
                subtitle: "Oyuncu · Kum Saati, Yörünge",
                rate: nil
            )
        )
    }
    .padding()
    .background(AppColor.backgrounds.surface)
}
