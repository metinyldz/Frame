//
//  SuggestionView.swift
//  Frame
//
//  Created by Metin Yıldız on 28.12.2026.
//

import SwiftUI

struct SuggestionView: View {
    private enum Layout {
        static let posterWidth: CGFloat = 224
        static let posterHeight: CGFloat = posterWidth / Constants.Size.posterAspectRatio
        static let chipBorderWidth: CGFloat = 1
        static let singleLineLimit: Int = 1

        static let placeholderTitle = "Son Fener"
        static let placeholderYear = "2025"
        static let placeholderGenres = "Gizem, Gerilim"
        static let placeholderRating = "7,9"
        static let placeholderOverview = "Issız bir adadaki son fener bekçisi, her gece aynı saatte kıyıya vuran işaretlerin peşine düşer. Fırtına yaklaşırken ışığın kime yol gösterdiği belirsizleşir."
    }

    var year: String = Layout.placeholderYear
    var genres: String = Layout.placeholderGenres

    var body: some View {
        ScrollView {
            VStack(spacing: .zero) {
                header
                
                posterInfo
            }
        }
        .scrollIfNeeded()
        .scrollIndicators(.hidden)
        .background(AppColor.backgrounds.background)
        .safeAreaInset(edge: .bottom, spacing: Constants.Spacing.md) {
            suggestionActionButtons
                .background(AppColor.backgrounds.surface)
        }
    }

    private var header: some View {
        HStack(spacing: Constants.Spacing.xs) {
            genreList

            genreList

            Spacer()

            Button("suggestion.changeSelection.title") {
                // TODO: Add action
            }
            .font(AppFont.link.font)
            .foregroundStyle(AppColor.accent.accent)
            .lineLimit(Layout.singleLineLimit)
        }
        .padding(.top, Constants.Spacing.lg)
        .padding(.horizontal, Constants.Spacing.screenHorizontal)
    }

    private var genreList: some View {
        HStack(spacing: Constants.Spacing.xs) {
            AppIcon.icons.film
                .resizable()
                .frame(
                    width: Constants.Size.smallIconWidth,
                    height: Constants.Size.smallIconHeight
                )
                .aspectRatio(contentMode: .fit)

            Text("undecided.contentType.movie")
                .foregroundStyle(AppColor.text.textPrimary)
                .font(AppFont.captionSemibold.font)
                .lineLimit(Layout.singleLineLimit)
        }
        .background(AppColor.backgrounds.surface, in: Capsule())
        .padding(Constants.Spacing.sm)
        .overlay(Capsule().strokeBorder(AppColor.lines.separator, lineWidth: Layout.chipBorderWidth))
    }

    private var posterInfo: some View {
        VStack(spacing: .zero) {
            AppIcon.common.posterPlaceholderFilmCard
                .resizable()
                .frame(width: Layout.posterWidth, height: Layout.posterHeight)
                .clipShape(RoundedRectangle(cornerRadius: Constants.CornerRadius.card))
                .clipped()
                .padding(.top, Constants.Spacing.md)

            Text(verbatim: Layout.placeholderTitle)
                .font(AppFont.heading6.font)
                .foregroundStyle(AppColor.text.textPrimary)
                .padding(.top, Constants.Spacing.md)

            HStack(spacing: Constants.Spacing.xxs) {
                AppIcon.icons.starFill
                    .resizable()
                    .renderingMode(.template)
                    .frame(
                        width: Constants.Size.smallIconWidth,
                        height: Constants.Size.smallIconHeight
                    )
                    .foregroundStyle(AppColor.accent.accent)

                Text(verbatim: Layout.placeholderRating)
                    .font(AppFont.linkBold.font)
                    .foregroundStyle(AppColor.text.textPrimary)

                Text(verbatim: "\(year) · \(genres)")
                    .font(AppFont.link.font)
                    .foregroundStyle(AppColor.text.textSecondary)
                    .padding(.leading, Constants.Spacing.xxs)
            }
            .padding(.top, Constants.Spacing.xxs)

            Text(verbatim: Layout.placeholderOverview)
                .font(AppFont.link.font)
                .foregroundStyle(AppColor.text.textSecondary)
                .padding(.top, Constants.Spacing.sm)
                .padding(.horizontal, Constants.Spacing.screenHorizontal)
        }
    }

    private var suggestionActionButtons: some View {
        HStack(spacing: Constants.Spacing.sm) {
            PrimaryActionButton(
                title: "suggestion.suggestAnother.title",
                icon: AppIcon.icons.shuffle,
                style: .secondary
            ) {
                // TODO: Add suggest another action
            }

            PrimaryActionButton(
                title: "suggestion.viewDetails.title"
            ) {
                // TODO: Add view details action
            }
        }
        .padding(.horizontal, Constants.Spacing.screenHorizontal)
        .padding(.bottom, Constants.Spacing.md)
    }
}

#Preview {
    NavigationStack {
        SuggestionView()
    }
}
