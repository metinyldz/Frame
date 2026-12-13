//
//  ContentPosterCard.swift
//  Frame
//
//  Created by Metin Yıldız on 4.12.2026.
//

import SwiftUI

struct ContentPosterCard: View {
    private enum Layout {
        static let ratingBadgeSpacing: CGFloat = 3
        static let ratingStarSize: CGFloat = 13
        static let ratingBadgeHorizontalPadding: CGFloat = 7
    }

    var posterWidth: CGFloat? = nil
    var imageUrl: URL?
    var rate: String
    var title: String
    var year: String

    var body: some View {
        VStack(spacing: Constants.Spacing.xs) {
            posterImage
                .roundedCorners(Constants.CornerRadius.poster)
                .overlay(alignment: .topLeading) {
                    if !rate.isEmpty {
                        ratingBadge
                    }
                }

            Text(title)
                .font(AppFont.headline.font)
                .frame(maxWidth: .infinity, alignment: .leading)
                .foregroundStyle(AppColor.text.textPrimary)
                .lineLimit(1)

            Text(year)
                .font(AppFont.footnote.font)
                .frame(maxWidth: .infinity, alignment: .leading)
                .foregroundStyle(AppColor.text.textSecondary)
                .lineLimit(1)
        }
        .frame(width: posterWidth)
    }

    private var ratingBadge: some View {
        HStack(spacing: Layout.ratingBadgeSpacing) {
            AppIcon.icons.starFill
                .renderingMode(.template)
                .resizable()
                .scaledToFit()
                .frame(width: Layout.ratingStarSize, height: Layout.ratingStarSize)
                .foregroundStyle(AppColor.accent.accent)
                .accessibilityHidden(true)

            Text(verbatim: rate)
                .font(AppFont.captionBold.font)
                .foregroundStyle(AppColor.text.textPrimary)
        }
        .padding(.horizontal, Layout.ratingBadgeHorizontalPadding)
        .frame(height: Constants.Size.ratingBadgeHeight)
        .background(AppColor.backgrounds.background, in: Capsule())
        .padding([.top, .leading], Constants.Spacing.xs)
    }

    @ViewBuilder
    private var posterImage: some View {
        // TODO: Load real image from imageUrl
        if let posterWidth {
            AppIcon.common.posterPlaceholderFilmCard
                .resizable()
                .scaledToFill()
                .frame(
                    width: posterWidth,
                    height: posterWidth / Constants.Size.posterAspectRatio
                )
                .clipped()
        } else {
            AppIcon.common.posterPlaceholderFilmCard
                .resizable()
                .aspectRatio(Constants.Size.posterAspectRatio, contentMode: .fit)
                .frame(maxWidth: .infinity)
        }
    }
}

#Preview {
    ContentPosterCard(
        posterWidth: Constants.Size.posterWidth,
        rate: "8,0",
        title: "Son Fener",
        year: "2025"
    )
}
