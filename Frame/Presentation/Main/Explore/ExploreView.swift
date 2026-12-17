//
//  ExploreView.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import SwiftUI

struct ExploreView: View {
    @Environment(NavigationState.self) private var navigationState
    @StateObject private var viewModel = ExploreViewModel()
    private enum Layout {
        static let brandIconSize: CGFloat = 22
        static let brandIconCornerRadius: CGFloat = 5
        static let titleTopSpacing: CGFloat = 26
        static let placeholderRuntime = "2 sa 18 dk"
    }

    var body: some View {
        ZStack {
            Color.white.ignoresSafeArea()
            
            VStack(spacing: .zero) {
                ScrollView(showsIndicators: false) {
                    infoHeader
                        .padding(.top, Constants.Spacing.md)
                        .padding(.horizontal, Constants.Spacing.screenHorizontal)
                    
                    trendingThisWeek
                        .padding(.top, Constants.Spacing.lg)
                    
                    popularMovies
                        .padding(.top, Constants.Spacing.xxl)
                    
                    popularSeries
                        .padding(.top, Constants.Spacing.xxl)
                    
                    popularActors
                        .padding(.top, Constants.Spacing.xxl)
                    
                    nowPlaying
                        .padding(.top, Constants.Spacing.xxl)
                    
                    topRated
                        .padding(.top, Constants.Spacing.xxl)
                    
                    Spacer()
                }
            }
        }
    }
    
    private var infoHeader: some View {
        VStack(spacing: .zero) {
            HStack(spacing: Constants.Spacing.xs) {
                AppIcon.appIcon
                    .resizable()
                    .scaledToFit()
                    .frame(width: Layout.brandIconSize, height: Layout.brandIconSize)
                    .clipShape(RoundedRectangle(cornerRadius: Layout.brandIconCornerRadius, style: .continuous))
                    .accessibilityHidden(true)
                
                Text(verbatim: "FRAME")
                    .font(AppFont.captionWordmark.font)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .foregroundStyle(AppColor.text.textPrimary)
            }
            
            Text("explore.title")
                .font(AppFont.heading5.font)
                .frame(maxWidth: .infinity, alignment: .leading)
                .foregroundStyle(AppColor.text.textPrimary)
                .accessibilityAddTraits(.isHeader)
                .padding(.top, Layout.titleTopSpacing)
        }
    }
    
    private var trendingThisWeek: some View {
        let title = "explore.trendingThisWeek.title"
        return ExploreContentSectionView(
            title: LocalizedStringKey(title),
            seeAllAccessibilityHint: "explore.trendingThisWeek.seeAll.accessibility.hint"
        ) {
            navigateToContentList(title: title)
        } content: {
            ForEach(0..<5, id: \.self) { _ in
                posterCardButton(
                    posterWidth: Constants.Size.featuredPosterWidth,
                    rate: "8,0",
                    title: "Son Fener",
                    year: "2025"
                )
            }
        }
    }
    
    private var popularMovies: some View {
        let title = "explore.popularMovies.title"
        return ExploreContentSectionView(
            title: LocalizedStringKey(title),
            seeAllAccessibilityHint: "explore.popularMovies.seeAll.accessibility.hint"
        ) {
            navigateToContentList(title: title)
        } content: {
            ForEach(0..<5, id: \.self) { _ in
                posterCardButton(
                    posterWidth: Constants.Size.posterWidth,
                    rate: "8,0",
                    title: "Kum Saati",
                    year: "2026"
                )
            }
        }
    }
    
    private var popularSeries: some View {
        let title = "explore.popularSeries.title"
        return ExploreContentSectionView(
            title: LocalizedStringKey(title),
            seeAllAccessibilityHint: "explore.popularSeries.seeAll.accessibility.hint"
        ) {
            navigateToContentList(title: title)
        } content: {
            ForEach(0..<5, id: \.self) { _ in
                posterCardButton(
                    posterWidth: Constants.Size.posterWidth,
                    rate: "8,0",
                    title: "Kuzey Hattı",
                    year: "2025"
                )
            }
        }
    }
    
    private var popularActors: some View {
        let actorName = "Metin Yıldız"
        return ExploreContentSectionView(
            title: "explore.popularActors.title",
            showsSeeAll: false
        ) {
            ForEach(0..<27, id: \.self) { index in
                Button {
                    navigateToCastDetail(id: index, name: actorName)
                } label: {
                    PersonCard(
                        cardSize: CGSize(width: 80, height: 80),
                        title: actorName,
                        description: "Kum Saati, Frame, Derin Mavi, . asd as dasdas das ."
                    )
                    .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .accessibilityHint("contentDetail.cast.accessibility.hint")
            }
        }
    }
    
    private var nowPlaying: some View {
        let title = "explore.nowPlaying.title"
        return ExploreContentSectionView(
            title: LocalizedStringKey(title),
            seeAllAccessibilityHint: "explore.nowPlaying.seeAll.accessibility.hint"
        ) {
            navigateToContentList(title: title)
        } content: {
            ForEach(0..<5, id: \.self) { _ in
                posterCardButton(
                    posterWidth: Constants.Size.posterWidth,
                    rate: "8,0",
                    title: "Yüksek İrtifa",
                    year: "2024"
                )
            }
        }
    }
    
    private var topRated: some View {
        let title = "explore.topRated.title"
        return ExploreContentSectionView(
            title: LocalizedStringKey(title),
            seeAllAccessibilityHint: "explore.topRated.seeAll.accessibility.hint"
        ) {
            navigateToContentList(title: title)
        } content: {
            ForEach(0..<5, id: \.self) { _ in
                posterCardButton(
                    posterWidth: Constants.Size.posterWidth,
                    rate: "8,0",
                    title: "Derin Mavi",
                    year: "2025"
                )
            }
        }
    }

    private func navigateToContentList(title: String) {
        navigationState.navigate(
            tab: .explore,
            to: .contentList(title: title, items: viewModel.makeMockContentListItems())
        )
    }

    private func posterCardButton(
        posterWidth: CGFloat,
        rate: String,
        title: String,
        year: String
    ) -> some View {
        Button {
            navigateToContentDetail(year: year)
        } label: {
            ContentPosterCard(
                posterWidth: posterWidth,
                rate: rate,
                title: title,
                year: year
            )
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityHint("home.goToContentDetail.accessibility.hint")
    }

    private func navigateToContentDetail(year: String) {
        navigationState.navigate(
            tab: .explore,
            to: .contentDetail(title: year, items: Layout.placeholderRuntime)
        )
    }

    private func navigateToCastDetail(id: Int, name: String) {
        navigationState.navigate(
            tab: .explore,
            to: .castDetail(id: id, name: name)
        )
    }
}

#Preview {
    ExploreView()
        .environment(NavigationState())
}
