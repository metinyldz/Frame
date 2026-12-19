//
//  ContentDetailView.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import SwiftUI

struct ContentDetailView: View {
    @Environment(NavigationState.self) private var navigationState
    @State private var isOverviewExpanded = false

    private enum Layout {
        // Backdrop
        static let backdropHeight: CGFloat = 330
        static let backdropGradientTopOpacity: Double = 0
        static let backdropGradientTopLocation: CGFloat = 0.45
        static let backdropGradientMiddleOpacity: Double = 0.85
        static let backdropGradientMiddleLocation: CGFloat = 0.86
        static let backdropGradientBottomLocation: CGFloat = 1

        // Layout & Header
        static let contentTopOffset: CGFloat = 240
        static let headerPosterWidth: CGFloat = 120
        static let headerPosterHeight: CGFloat = headerPosterWidth / Constants.Size.posterAspectRatio
        static let headerTextSpacing: CGFloat = 6

        // Controls & Borders
        static let borderWidth: CGFloat = 1
        static let favoriteIconSize: CGFloat = 20
        static let favoriteButtonVerticalPadding: CGFloat = 14

        // Overview
        static let overviewCollapsedLineLimit: Int = 3
        static let overviewLineSpacing: CGFloat = 2
        static let overviewAnimationDuration: Double = 0.2

        // Cast & Related Cards
        static let castAvatarSize: CGFloat = 80
        static let relatedPosterHeight: CGFloat = Constants.Size.posterWidth / Constants.Size.posterAspectRatio
        static let ratingBadgeSpacing: CGFloat = 3
        static let ratingStarSize: CGFloat = 13

        // Typography & Placeholder
        static let singleLineLimit: Int = 1
        static let cardTextLineLimit: Int = 2
        static let placeholderItemCount: Int = 5
        static let placeholderCastName = "Deniz Arslan"
        static let placeholderYear = "2026"
        static let placeholderRuntime = "2 sa 18 dk"
    }

    var body: some View {
        ScrollView(showsIndicators: false) {
            ZStack(alignment: .top) {
                // TODO: Add Poster Image
                AppIcon.common.posterPlaceholderFilmCard
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(maxWidth: .infinity)
                    .frame(height: Layout.backdropHeight)
                    .clipped()
                    .overlay {
                        LinearGradient(
                            stops: [
                                .init(
                                    color: AppColor.backgrounds.background.opacity(Layout.backdropGradientTopOpacity),
                                    location: Layout.backdropGradientTopLocation
                                ),
                                .init(
                                    color: AppColor.backgrounds.background.opacity(Layout.backdropGradientMiddleOpacity),
                                    location: Layout.backdropGradientMiddleLocation
                                ),
                                .init(
                                    color: AppColor.backgrounds.background,
                                    location: Layout.backdropGradientBottomLocation
                                )
                            ],
                            startPoint: .top, endPoint: .bottom
                        )
                    }
                
                VStack(spacing: .zero) {
                    header
                        .padding(.top, Layout.contentTopOffset)
                        .padding(.horizontal, Constants.Spacing.screenHorizontal)
                    
                    genreList
                        .padding(.top, Constants.Spacing.md)
                    
                    favoriteButton
                        .padding(.top, Constants.Spacing.lg)
                        .padding(.horizontal, Constants.Spacing.screenHorizontal)
                    
                    overview
                        .padding(.top, Constants.Spacing.lg)
                        .padding(.horizontal, Constants.Spacing.screenHorizontal)
                    
                    castList
                        .padding(.top, Constants.Spacing.lg)
                    
                    relatedContents
                        .padding(.top, Constants.Spacing.xxl)
                }
            }
        }
        .ignoresSafeArea(edges: .top)
        .background(AppColor.backgrounds.background)
    }
    
    private var backdropImage: some View {
        EmptyView()
    }
    
    private var header: some View {
        HStack(spacing: Constants.Spacing.md) {
            AppIcon.common.posterPlaceholderFilmCard
                .resizable()
                .frame(width: Layout.headerPosterWidth, height: Layout.headerPosterHeight)
                .roundedCorners(Constants.CornerRadius.poster)
                .clipped()
          
            VStack(spacing: Layout.headerTextSpacing) {
                Text(verbatim: "Kum Saati")
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .font(AppFont.heading6Heavy.font)
                    .foregroundStyle(AppColor.text.textPrimary)
                
                Text(verbatim: "2026 · 2 sa 18 dk")
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .font(AppFont.link.font)
                    .foregroundStyle(AppColor.text.textSecondary)
                
                HStack(spacing: .zero) {
                    AppIcon.icons.starFill
                        .renderingMode(.template)
                        .foregroundStyle(AppColor.accent.accent)
                    
                    Text(verbatim: "8,4/ 10 · TMDB")
                        .font(AppFont.linkBold.font)
                        .foregroundStyle(AppColor.text.textSecondary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
    }
    
    private var genreList: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: Constants.Spacing.xs) {
                Spacer(minLength: Constants.Spacing.screenHorizontal)
                
                ForEach(0..<Layout.placeholderItemCount, id: \.self) { _ in
                    Text(verbatim: "Bilim Kurgu")
                        .lineLimit(Layout.singleLineLimit)
                        .padding(Constants.Spacing.xs)
                        .background(AppColor.backgrounds.surface, in: Capsule())
                        .overlay(Capsule().strokeBorder(AppColor.lines.separator, lineWidth: Layout.borderWidth))
                }
                
                Spacer(minLength: Constants.Spacing.screenHorizontal)
            }
        }
    }
    
    private var favoriteButton: some View {
        Button {
            print("Favoriye eklendi")
        } label: {
            HStack(spacing: Constants.Spacing.xs) {
                AppIcon.icons.heart
                    .resizable()
                    .renderingMode(.template)
                    .frame(width: Layout.favoriteIconSize, height: Layout.favoriteIconSize)
                    .foregroundStyle(AppColor.accent.accent)
                
                Text("contentDetail.addToFavorites.title")
                    .foregroundStyle(AppColor.text.textPrimary)
                    .font(AppFont.heading12Semibold.font)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, Layout.favoriteButtonVerticalPadding)
        }
        .background(AppColor.backgrounds.surface, in: RoundedRectangle(cornerRadius: Constants.CornerRadius.card))
        .overlay(
            RoundedRectangle(cornerRadius: Constants.CornerRadius.card)
                .strokeBorder(AppColor.lines.separator, lineWidth: Layout.borderWidth)
        )

    }
    
    private var overview: some View {
        VStack(alignment: .leading, spacing: Constants.Spacing.xs) {
            Text("contentDetail.overview.title")
                .frame(maxWidth: .infinity, alignment: .leading)
                .lineLimit(Layout.singleLineLimit)
                .font(AppFont.heading10.font)
                .foregroundStyle(AppColor.text.textPrimary)

            Text(verbatim: "Çölün ortasında zamanı durduran bir kum saati bulan genç haritacı Mira, kaybolan kervanların izini sürerken bin yıllık bir sırrın parçası olduğunu fark eder. Zaman daraldıkça geçmişi değiştirmenin bedelini de öğrenecektir.")
                .font(AppFont.heading12Long.font)
                .lineSpacing(Layout.overviewLineSpacing)
                .foregroundStyle(AppColor.text.textPrimary)
                .multilineTextAlignment(.leading)
                .lineLimit(isOverviewExpanded ? nil : Layout.overviewCollapsedLineLimit)
                .frame(maxWidth: .infinity, alignment: .leading)

            Button {
                withAnimation(.easeInOut(duration: Layout.overviewAnimationDuration)) {
                    isOverviewExpanded.toggle()
                }
            } label: {
                Text(isOverviewExpanded ? "contentDetail.readLess.title" : "contentDetail.readMore.title")
                    .font(AppFont.linkSemibold.font)
                    .foregroundStyle(AppColor.accent.accent)
                    .frame(height: Constants.Size.minTapTarget, alignment: .center)
            }
            .buttonStyle(.plain)
        }
    }
    
    private var castList: some View {
        VStack(spacing: .zero) {
            Text("contentDetail.cast.title")
                .frame(maxWidth: .infinity, alignment: .leading)
                .font(AppFont.heading9.font)
                .foregroundStyle(AppColor.text.textPrimary)
                .padding(.horizontal, Constants.Spacing.screenHorizontal)
                .padding(.bottom, Constants.Spacing.md)
            
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: Constants.Spacing.sm) {
                    Spacer(minLength: Constants.Spacing.screenHorizontal)
                    
                    ForEach(0..<Layout.placeholderItemCount, id: \.self) { index in
                        Button {
                            navigateToCastDetail(id: index, name: Layout.placeholderCastName)
                        } label: {
                            VStack(spacing: .zero) {
                                AppIcon.common.personPlaceholder
                                    .resizable()
                                    .frame(width: Layout.castAvatarSize, height: Layout.castAvatarSize)
                                    .aspectRatio(contentMode: .fit)
                                    .padding(.bottom, Constants.Spacing.xs)
                                
                                Text(verbatim: Layout.placeholderCastName)
                                    .frame(maxWidth: .infinity, alignment: .center)
                                    .font(AppFont.captionSemibold.font)
                                    .foregroundStyle(AppColor.text.textPrimary)
                                    .lineLimit(Layout.cardTextLineLimit)
                                
                                Text(verbatim: "Mira")
                                    .frame(maxWidth: .infinity, alignment: .center)
                                    .font(AppFont.heading13.font)
                                    .foregroundStyle(AppColor.text.textSecondary)
                                    .lineLimit(Layout.cardTextLineLimit)
                            }
                            .frame(width: Layout.castAvatarSize)
                            .contentShape(Rectangle())
                        }
                        .buttonStyle(.plain)
                        .accessibilityHint("contentDetail.cast.accessibility.hint")
                    }
                    
                    Spacer(minLength: Constants.Spacing.screenHorizontal)
                }
            }
        }
    }
    
    private var relatedContents: some View {
        VStack(spacing: .zero) {
            Text("contentDetail.similar.title")
                .frame(maxWidth: .infinity, alignment: .leading)
                .font(AppFont.heading9.font)
                .foregroundStyle(AppColor.text.textPrimary)
                .padding(.horizontal, Constants.Spacing.screenHorizontal)
                .padding(.bottom, Constants.Spacing.md)
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: Constants.Spacing.sm) {
                    Spacer(minLength: Constants.Spacing.screenHorizontal)
                    
                    ForEach(0..<Layout.placeholderItemCount, id: \.self) { _ in
                        Button {
                            navigateToContentDetail()
                        } label: {
                            VStack(spacing: .zero) {
                                AppIcon.common.posterPlaceholderFilmCard
                                    .resizable()
                                    .frame(width: Constants.Size.posterWidth, height: Layout.relatedPosterHeight)
                                    .roundedCorners(Constants.CornerRadius.poster)
                                    .clipped()
                                    .overlay(alignment: .topLeading) {
                                        HStack(spacing: Layout.ratingBadgeSpacing) {
                                            AppIcon.icons.starFill
                                                .resizable()
                                                .renderingMode(.template)
                                                .frame(width: Layout.ratingStarSize, height: Layout.ratingStarSize)
                                                .foregroundStyle(AppColor.accent.accent)
                                                .aspectRatio(contentMode: .fit)
                                                .padding(.leading, Constants.Spacing.xs)
                                            
                                            Text(verbatim: "8,0")
                                                .font(AppFont.heading13Bold.font)
                                                .foregroundStyle(AppColor.text.textPrimary)
                                                .lineLimit(Layout.singleLineLimit)
                                                .padding(.trailing, Constants.Spacing.xs)
                                                .padding(.vertical, Constants.Spacing.xxs)
                                            
                                        }
                                        .background(AppColor.backgrounds.surface, in: Capsule())
                                        .padding(.top, Constants.Spacing.xs)
                                        .padding(.leading, Constants.Spacing.xs)
                                    }
                                    .padding(.bottom, Constants.Spacing.xs)
                                
                                Text(verbatim: "Yörünge")
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .font(AppFont.linkSemibold.font)
                                    .foregroundStyle(AppColor.text.textPrimary)
                                    .lineLimit(Layout.cardTextLineLimit)
                                
                                Text(verbatim: Layout.placeholderYear)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .font(AppFont.caption.font)
                                    .foregroundStyle(AppColor.text.textSecondary)
                                    .lineLimit(Layout.cardTextLineLimit)
                            }
                            .frame(width: Constants.Size.posterWidth)
                            .contentShape(Rectangle())
                        }
                        .buttonStyle(.plain)
                        .accessibilityHint("home.goToContentDetail.accessibility.hint")
                    }
                    
                    Spacer(minLength: Constants.Spacing.screenHorizontal)
                }
            }
        }
    }

    private func navigateToCastDetail(id: Int, name: String) {
        navigationState.navigate(to: .castDetail(id: id, name: name))
    }

    private func navigateToContentDetail() {
        navigationState.navigate(
            to: .contentDetail(
                title: Layout.placeholderYear,
                items: Layout.placeholderRuntime
            )
        )
    }
}

#Preview {
    ContentDetailView()
        .environment(NavigationState())
        .environment(\.locale, Locale(identifier: "tr"))
}
