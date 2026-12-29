//
//  ExploreView.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import SwiftUI

struct ExploreView: View {
    @Environment(NavigationState.self) private var navigationState
    @StateObject private var viewModel = ExploreViewModel(
        getPopularMoviesUseCase: AppDependencies.live.getPopularMoviesUseCase
    )
    private enum Layout {
        static let brandIconSize: CGFloat = 22
        static let brandIconCornerRadius: CGFloat = 5
        static let titleTopSpacing: CGFloat = 26
        static let placeholderRuntime = "2 sa 18 dk"
        static let placeholderCardCount = 5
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
                .scrollIfNeeded()
                .refreshable {
                    await viewModel.refreshPopularMovies()
                }
            }
        }
        .navigationTitle(MainTab.explore.title)
        .navigationBarTitleDisplayMode(.large)
        .task {
            await viewModel.loadPopularMovies()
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
        let items = viewModel.popularMovies
        return ExploreContentSectionView(
            title: LocalizedStringKey(title),
            showsSeeAll: !items.isEmpty,
            seeAllAccessibilityHint: "explore.popularMovies.seeAll.accessibility.hint"
        ) {
            navigateToContentList(title: title, items: items)
        } content: {
            switch viewModel.popularMoviesState {
            case .idle, .loading:
                ForEach(0..<Layout.placeholderCardCount, id: \.self) { _ in
                    ContentPosterCard(
                        posterWidth: Constants.Size.posterWidth,
                        rate: "8,0",
                        title: "Kum Saati",
                        year: "2026"
                    )
                    .redacted(reason: .placeholder)
                    .allowsHitTesting(false)
                }

            case .loaded(let movies):
                if movies.isEmpty {
                    sectionMessageView(message: Text("explore.section.empty"))
                } else {
                    ForEach(movies) { movie in
                        posterCardButton(
                            posterWidth: Constants.Size.posterWidth,
                            imageUrl: movie.posterURL,
                            rate: movie.rate,
                            title: movie.title,
                            year: movie.year
                        )
                    }
                }

            case .failed(let message):
                sectionErrorView(message: message) {
                    Task {
                        await viewModel.retryPopularMovies()
                    }
                }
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

    private func navigateToContentList(title: String, items: [ContentListItem]? = nil) {
        navigationState.navigate(
            tab: .explore,
            to: .contentList(title: title, items: items)
        )
    }

    private func posterCardButton(
        posterWidth: CGFloat,
        imageUrl: URL? = nil,
        rate: String,
        title: String,
        year: String
    ) -> some View {
        Button {
            navigateToContentDetail(year: year)
        } label: {
            ContentPosterCard(
                posterWidth: posterWidth,
                imageUrl: imageUrl,
                rate: rate,
                title: title,
                year: year
            )
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityHint("home.goToContentDetail.accessibility.hint")
    }

    private func sectionMessageView(message: Text) -> some View {
        message
            .font(AppFont.link.font)
            .foregroundStyle(AppColor.text.textSecondary)
            .multilineTextAlignment(.center)
            .padding(Constants.Spacing.md)
            .containerRelativeFrame(.horizontal) { width, _ in
                max(width - Constants.Spacing.screenHorizontal * 2, 0)
            }
            .background(
                AppColor.backgrounds.fill,
                in: RoundedRectangle(cornerRadius: Constants.CornerRadius.card, style: .continuous)
            )
    }

    private func sectionErrorView(message: String, onRetry: @escaping () -> Void) -> some View {
        VStack(spacing: Constants.Spacing.sm) {
            Text(verbatim: message)
                .font(AppFont.link.font)
                .foregroundStyle(AppColor.text.textSecondary)
                .multilineTextAlignment(.center)

            Button(action: onRetry) {
                Text("common.retry")
                    .font(AppFont.linkSemibold.font)
                    .foregroundStyle(AppColor.accent.accentInk)
            }
            .buttonStyle(.plain)
        }
        .padding(Constants.Spacing.md)
        .containerRelativeFrame(.horizontal) { width, _ in
            max(width - Constants.Spacing.screenHorizontal * 2, 0)
        }
        .background(
            AppColor.backgrounds.fill,
            in: RoundedRectangle(cornerRadius: Constants.CornerRadius.card, style: .continuous)
        )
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
