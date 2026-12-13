//
//  ContentDetailView.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import SwiftUI

struct ContentDetailView: View {
    @Environment(NavigationState.self) private var navigationState
    @Environment(\.dismiss) private var dismiss
    @State private var viewModel: ContentDetailViewModel

    private enum Layout {
        static let contentTopOffset: CGFloat = 240
        static let contentBottomPadding: CGFloat = 58
        static let backButtonTopOffset: CGFloat = 4
        static let backButtonBackgroundOpacity: Double = 0.92
        static let backButtonIconSize: CGFloat = 20
        static let posterWidth: CGFloat = 120
        static let posterHeight: CGFloat = 180
        static let headerTextSpacing: CGFloat = 6
        static let headerTextBottomPadding: CGFloat = 2
        static let headerTitleLineLimit: Int = 2
        static let ratingGroupSpacing: CGFloat = 6
        static let headerStarSize: CGFloat = 16
        static let borderWidth: CGFloat = 1
        static let favoriteButtonHorizontalPadding: CGFloat = 20
        static let favoriteIconSize: CGFloat = 20
        static let overviewCollapsedLineLimit: Int = 3
        static let overviewLineSpacing: CGFloat = 2
        static let overviewAnimationDuration: Double = 0.2
    }

    init(year: String? = nil, duration: String? = nil) {
        _viewModel = State(initialValue: ContentDetailViewModel(year: year, duration: duration))
    }

    var body: some View {
        ZStack(alignment: .topLeading) {
            AppColor.backgrounds.background
                .ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                ZStack(alignment: .top) {
                    ContentDetailBackdropView(backdropURL: viewModel.content.backdropURL)

                    VStack(alignment: .leading, spacing: .zero) {
                        headerSection
                            .padding(.top, Layout.contentTopOffset)

                        genreChipsSection
                            .padding(.top, Constants.Spacing.md)

                        favoriteButtonSection
                            .padding(.top, Constants.Spacing.md)

                        overviewSection
                            .padding(.top, Constants.Spacing.lg)

                        castSection
                            .padding(.top, Constants.Spacing.md)

                        similarSection
                            .padding(.top, Constants.Spacing.xl)
                    }
                    .padding(.bottom, Layout.contentBottomPadding)
                }
            }
            .ignoresSafeArea(edges: .top)

            backButton
                .padding(.top, Layout.backButtonTopOffset)
                .padding(.leading, Constants.Spacing.screenHorizontal)
        }
        .toolbar(.hidden, for: .navigationBar)
    }

    private var backButton: some View {
        Button(action: handleBackTap) {
            AppIcon.icons.chevronLeft
                .renderingMode(.template)
                .resizable()
                .scaledToFit()
                .frame(width: Layout.backButtonIconSize, height: Layout.backButtonIconSize)
                .foregroundStyle(AppColor.text.textPrimary)
                .frame(width: Constants.Size.iconButton, height: Constants.Size.iconButton)
                .background(
                    AppColor.backgrounds.surface.opacity(Layout.backButtonBackgroundOpacity),
                    in: Circle()
                )
                .floatingButtonShadow()
        }
        .buttonStyle(.plain)
        .accessibilityLabel("contentDetail.back.accessibility.label")
    }

    private var headerSection: some View {
        HStack(alignment: .bottom, spacing: Constants.Spacing.md) {
            // TODO: Load real poster image from viewModel.content.posterURL
            AppIcon.common.posterPlaceholderFilmCard
                .resizable()
                .scaledToFill()
                .frame(width: Layout.posterWidth, height: Layout.posterHeight)
                .background(AppColor.backgrounds.fill)
                .roundedCorners(Constants.CornerRadius.poster)
                .detailPosterShadow()

            VStack(alignment: .leading, spacing: Layout.headerTextSpacing) {
                Text(verbatim: viewModel.content.title)
                    .font(AppFont.title1Heavy.font)
                    .tracking(AppFont.title1Heavy.tracking)
                    .foregroundStyle(AppColor.text.textPrimary)
                    .multilineTextAlignment(.leading)
                    .lineLimit(Layout.headerTitleLineLimit)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .accessibilityAddTraits(.isHeader)

                Text(verbatim: "\(viewModel.content.releaseYear) · \(viewModel.content.runtimeText)")
                    .font(AppFont.subheadline.font)
                    .foregroundStyle(AppColor.text.textSecondary)
                    .lineLimit(1)
                    .frame(maxWidth: .infinity, alignment: .leading)

                ratingRow
            }
            .padding(.bottom, Layout.headerTextBottomPadding)
        }
        .padding(.horizontal, Constants.Spacing.screenHorizontal)
    }

    private var ratingRow: some View {
        HStack(alignment: .center, spacing: Layout.ratingGroupSpacing) {
            HStack(alignment: .center, spacing: Constants.Spacing.xxs) {
                AppIcon.icons.starFill
                    .renderingMode(.template)
                    .resizable()
                    .scaledToFit()
                    .frame(width: Layout.headerStarSize, height: Layout.headerStarSize)
                    .foregroundStyle(AppColor.accent.accent)
                    .accessibilityHidden(true)

                Text(verbatim: viewModel.content.voteAverageText)
                    .font(AppFont.subheadlineBold.font)
                    .monospacedDigit()
                    .foregroundStyle(AppColor.text.textPrimary)
            }

            Text("contentDetail.rating.sourceSuffix")
                .font(AppFont.footnote.font)
                .foregroundStyle(AppColor.text.textSecondary)
        }
    }

    private var genreChipsSection: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: Constants.Spacing.xs) {
                ForEach(viewModel.content.genres, id: \.self) { genre in
                    Text(verbatim: genre)
                        .font(AppFont.footnoteMedium.font)
                        .foregroundStyle(AppColor.text.textPrimary)
                        .lineLimit(1)
                        .padding(.horizontal, Constants.Spacing.sm)
                        .frame(height: Constants.Size.chipHeight)
                        .background(AppColor.backgrounds.surface, in: Capsule())
                        .overlay {
                            Capsule()
                                .strokeBorder(AppColor.lines.separator, lineWidth: Layout.borderWidth)
                        }
                }
            }
            .padding(.horizontal, Constants.Spacing.screenHorizontal)
        }
    }

    private var favoriteButtonSection: some View {
        Button {
            viewModel.toggleFavorite()
        } label: {
            HStack(spacing: Constants.Spacing.xs) {
                (viewModel.isFavorite ? AppIcon.icons.heartFill : AppIcon.icons.heart)
                    .renderingMode(.template)
                    .resizable()
                    .scaledToFit()
                    .frame(width: Layout.favoriteIconSize, height: Layout.favoriteIconSize)
                    .foregroundStyle(AppColor.accent.accent)
                    .accessibilityHidden(true)

                Text(viewModel.isFavorite ? "contentDetail.addedToFavorites.title" : "contentDetail.addToFavorites.title")
                    .font(AppFont.headline.font)
                    .foregroundStyle(AppColor.text.textPrimary)
            }
            .padding(.horizontal, Layout.favoriteButtonHorizontalPadding)
            .frame(maxWidth: .infinity)
            .frame(height: Constants.Size.buttonHeight)
            .background(
                AppColor.backgrounds.surface,
                in: RoundedRectangle(cornerRadius: Constants.CornerRadius.card, style: .continuous)
            )
            .overlay {
                RoundedRectangle(cornerRadius: Constants.CornerRadius.card, style: .continuous)
                    .strokeBorder(AppColor.lines.separator, lineWidth: Layout.borderWidth)
            }
        }
        .buttonStyle(.plain)
        .padding(.horizontal, Constants.Spacing.screenHorizontal)
    }

    private var overviewSection: some View {
        VStack(alignment: .leading, spacing: .zero) {
            Text("contentDetail.overview.title")
                .font(AppFont.title3.font)
                .foregroundStyle(AppColor.text.textPrimary)
                .frame(maxWidth: .infinity, alignment: .leading)
                .accessibilityAddTraits(.isHeader)

            Text(verbatim: viewModel.content.overview)
                .font(AppFont.bodyLong.font)
                .lineSpacing(Layout.overviewLineSpacing)
                .foregroundStyle(AppColor.text.textPrimary)
                .multilineTextAlignment(.leading)
                .lineLimit(viewModel.isOverviewExpanded ? nil : Layout.overviewCollapsedLineLimit)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.top, Constants.Spacing.xs)

            Button {
                withAnimation(.easeInOut(duration: Layout.overviewAnimationDuration)) {
                    viewModel.toggleOverview()
                }
            } label: {
                Text(viewModel.isOverviewExpanded ? "contentDetail.readLess.title" : "contentDetail.readMore.title")
                    .font(AppFont.subheadlineSemibold.font)
                    .foregroundStyle(AppColor.accent.accentInk)
                    .frame(height: Constants.Size.minTapTarget, alignment: .center)
            }
            .buttonStyle(.plain)
        }
        .padding(.horizontal, Constants.Spacing.screenHorizontal)
    }

    private var castSection: some View {
        VStack(alignment: .leading, spacing: Constants.Spacing.xs) {
            ContentDetailSectionHeader(title: "contentDetail.cast.title")

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(alignment: .top, spacing: Constants.Spacing.sm) {
                    ForEach(viewModel.content.cast) { member in
                        Button {
                            navigationState.navigate(
                                to: .castDetail(id: member.id, name: member.name)
                            )
                        } label: {
                            ContentDetailCastCard(item: member)
                        }
                        .buttonStyle(.plain)
                        .accessibilityHint("contentDetail.cast.accessibility.hint")
                    }
                }
                .padding(.horizontal, Constants.Spacing.screenHorizontal)
            }
        }
    }

    private var similarSection: some View {
        VStack(alignment: .leading, spacing: Constants.Spacing.xs) {
            ContentDetailSectionHeader(title: "contentDetail.similar.title")

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(alignment: .top, spacing: Constants.Spacing.sm) {
                    ForEach(viewModel.content.similarItems) { item in
                        Button {
                            navigationState.navigate(
                                to: .contentDetail(
                                    title: item.year,
                                    items: viewModel.content.runtimeText
                                )
                            )
                        } label: {
                            ContentPosterCard(
                                posterWidth: Constants.Size.posterWidth,
                                rate: item.rate,
                                title: item.title,
                                year: item.year
                            )
                        }
                        .buttonStyle(.plain)
                        .accessibilityHint("home.goToContentDetail.accessibility.hint")
                    }
                }
                .padding(.horizontal, Constants.Spacing.screenHorizontal)
            }
            .scrollClipDisabled()
        }
    }

    private func handleBackTap() {
        if navigationState.isTabBarHidden {
            navigationState.pop(tab: navigationState.selectedTab)
        } else {
            dismiss()
        }
    }
}

#Preview {
    ContentDetailView(year: "2026", duration: "2 sa 18 dk")
        .environment(NavigationState())
        .environment(\.locale, Locale(identifier: "tr"))
}
