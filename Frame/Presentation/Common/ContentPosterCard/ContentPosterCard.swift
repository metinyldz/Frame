//
//  ContentPosterCard.swift
//  Frame
//
//  Created by Metin Yıldız on 4.12.2026.
//

import SwiftUI

struct ContentPosterCard: View {
    enum TextSize {
        case regular
        case compact

        var titleFont: Font {
            switch self {
            case .regular: AppFont.subheadlineSemibold.font
            case .compact: AppFont.footnoteSemibold.font
            }
        }

        var yearFont: Font {
            switch self {
            case .regular: AppFont.footnote.font
            case .compact: AppFont.caption.font
            }
        }
    }

    private enum Layout {
        static let ratingBadgeSpacing: CGFloat = 3
        static let ratingStarSize: CGFloat = 13
        static let ratingBadgeLeadingPadding: CGFloat = 5
        static let ratingBadgeTrailingPadding: CGFloat = 7
        static let ratingBadgeBackgroundOpacity: Double = 0.92
        static let textSpacing: CGFloat = 2
        static let textHorizontalPadding: CGFloat = 2
    }

    var posterWidth: CGFloat? = nil
    var textSize: TextSize = .regular
    var imageUrl: URL?
    var rate: String
    var title: String
    var year: String

    var body: some View {
        VStack(alignment: .leading, spacing: Constants.Spacing.xs) {
            posterImage
                .background(AppColor.backgrounds.fill)
                .roundedCorners(Constants.CornerRadius.poster)
                .posterShadow()
                .overlay(alignment: .topLeading) {
                    if !rate.isEmpty {
                        ratingBadge
                    }
                }

            VStack(alignment: .leading, spacing: Layout.textSpacing) {
                Text(title)
                    .font(textSize.titleFont)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .foregroundStyle(AppColor.text.textPrimary)
                    .lineLimit(1)
                    .truncationMode(.tail)

                Text(year)
                    .font(textSize.yearFont)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .foregroundStyle(AppColor.text.textSecondary)
                    .lineLimit(1)
            }
            .padding(.horizontal, Layout.textHorizontalPadding)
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
                .monospacedDigit()
                .foregroundStyle(AppColor.text.textPrimary)
        }
        .padding(.leading, Layout.ratingBadgeLeadingPadding)
        .padding(.trailing, Layout.ratingBadgeTrailingPadding)
        .frame(height: Constants.Size.ratingBadgeHeight)
        .background(
            AppColor.backgrounds.surface.opacity(Layout.ratingBadgeBackgroundOpacity),
            in: Capsule()
        )
        .ratingBadgeShadow()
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
