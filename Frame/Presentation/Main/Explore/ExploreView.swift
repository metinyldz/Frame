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
        getTrendingThisWeekUseCase: AppDependencies.live.getTrendingThisWeekUseCase,
        getPopularMoviesUseCase: AppDependencies.live.getPopularMoviesUseCase,
        getTvSeriesUseCase: AppDependencies.live.getTvSeriesUseCase,
        getPopularPeopleUseCase: AppDependencies.live.getPopularPeopleUseCase,
        getNowPlayingMoviesUseCase: AppDependencies.live.getNowPlayingMoviesUseCase,
        getTopRatedMoviesUseCase: AppDependencies.live.getTopRatedMoviesUseCase
    )
    private enum Layout {
        static let brandIconSize: CGFloat = 22
        static let brandIconCornerRadius: CGFloat = 5
        static let titleTopSpacing: CGFloat = 26
        static let personCardSize = CGSize(width: 80, height: 80)
        static let placeholderRuntime = "2 sa 18 dk"
        static let placeholderCardCount = 5
    }

    var body: some View {
        ZStack {
            AppColor.backgrounds.background.ignoresSafeArea()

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
                    await viewModel.refreshAll()
                }
            }
        }
        .navigationTitle(MainTab.explore.title)
        .navigationBarTitleDisplayMode(.large)
        .task {
            await viewModel.loadAll()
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
        let items = viewModel.trendingThisWeekState.items
        return ExploreContentSectionView(
            title: LocalizedStringKey(title),
            showsSeeAll: !items.isEmpty,
            seeAllAccessibilityHint: "explore.trendingThisWeek.seeAll.accessibility.hint"
        ) {
            navigateToContentList(title: title, items: items)
        } content: {
            posterSectionContent(
                state: viewModel.trendingThisWeekState,
                posterWidth: Constants.Size.featuredPosterWidth,
                placeholderTitle: "Son Fener",
                placeholderYear: "2025"
            ) {
                Task {
                    await viewModel.retry(.trendingThisWeek)
                }
            }
        }
    }

    private var popularMovies: some View {
        let title = "explore.popularMovies.title"
        let items = viewModel.popularMoviesState.items
        return ExploreContentSectionView(
            title: LocalizedStringKey(title),
            showsSeeAll: !items.isEmpty,
            seeAllAccessibilityHint: "explore.popularMovies.seeAll.accessibility.hint"
        ) {
            navigateToContentList(title: title, items: items)
        } content: {
            posterSectionContent(
                state: viewModel.popularMoviesState,
                posterWidth: Constants.Size.posterWidth,
                placeholderTitle: "Kum Saati",
                placeholderYear: "2026"
            ) {
                Task {
                    await viewModel.retry(.popularMovies)
                }
            }
        }
    }

    private var popularSeries: some View {
        let title = "explore.popularSeries.title"
        let items = viewModel.popularSeriesState.items
        return ExploreContentSectionView(
            title: LocalizedStringKey(title),
            showsSeeAll: !items.isEmpty,
            seeAllAccessibilityHint: "explore.popularSeries.seeAll.accessibility.hint"
        ) {
            navigateToContentList(title: title, items: items)
        } content: {
            posterSectionContent(
                state: viewModel.popularSeriesState,
                posterWidth: Constants.Size.posterWidth,
                placeholderTitle: "Kuzey Hattı",
                placeholderYear: "2025"
            ) {
                Task {
                    await viewModel.retry(.popularSeries)
                }
            }
        }
    }

    private var popularActors: some View {
        ExploreContentSectionView(
            title: "explore.popularActors.title",
            showsSeeAll: false
        ) {
            switch viewModel.popularActorsState {
            case .idle, .loading:
                ForEach(0..<Layout.placeholderCardCount, id: \.self) { _ in
                    PersonCard(
                        cardSize: Layout.personCardSize,
                        title: "Deniz Arslan",
                        description: "Kum Saati, Derin Mavi"
                    )
                    .redacted(reason: .placeholder)
                    .allowsHitTesting(false)
                }

            case .loaded(let actors):
                if actors.isEmpty {
                    sectionMessageView(message: Text("explore.section.empty"))
                } else {
                    ForEach(actors) { actor in
                        Button {
                            navigateToCastDetail(id: actor.id, name: actor.name)
                        } label: {
                            PersonCard(
                                cardSize: Layout.personCardSize,
                                imageUrl: actor.profileImageURL,
                                title: actor.name,
                                description: actor.knownFor
                            )
                            .contentShape(Rectangle())
                        }
                        .buttonStyle(.plain)
                        .accessibilityHint("contentDetail.cast.accessibility.hint")
                    }
                }

            case .failed(let message):
                sectionErrorView(message: message) {
                    Task {
                        await viewModel.retry(.popularActors)
                    }
                }
            }
        }
    }

    private var nowPlaying: some View {
        let title = "explore.nowPlaying.title"
        let items = viewModel.nowPlayingMoviesState.items
        return ExploreContentSectionView(
            title: LocalizedStringKey(title),
            showsSeeAll: !items.isEmpty,
            seeAllAccessibilityHint: "explore.nowPlaying.seeAll.accessibility.hint"
        ) {
            navigateToContentList(title: title, items: items)
        } content: {
            posterSectionContent(
                state: viewModel.nowPlayingMoviesState,
                posterWidth: Constants.Size.posterWidth,
                placeholderTitle: "Yüksek İrtifa",
                placeholderYear: "2024"
            ) {
                Task {
                    await viewModel.retry(.nowPlayingMovies)
                }
            }
        }
    }

    private var topRated: some View {
        let title = "explore.topRated.title"
        let items = viewModel.topRatedMoviesState.items
        return ExploreContentSectionView(
            title: LocalizedStringKey(title),
            showsSeeAll: !items.isEmpty,
            seeAllAccessibilityHint: "explore.topRated.seeAll.accessibility.hint"
        ) {
            navigateToContentList(title: title, items: items)
        } content: {
            posterSectionContent(
                state: viewModel.topRatedMoviesState,
                posterWidth: Constants.Size.posterWidth,
                placeholderTitle: "Derin Mavi",
                placeholderYear: "2025"
            ) {
                Task {
                    await viewModel.retry(.topRatedMovies)
                }
            }
        }
    }

    @ViewBuilder
    private func posterSectionContent(
        state: ExploreViewModel.LoadState<[ContentListItem]>,
        posterWidth: CGFloat,
        placeholderTitle: String,
        placeholderYear: String,
        onRetry: @escaping () -> Void
    ) -> some View {
        switch state {
        case .idle, .loading:
            ForEach(0..<Layout.placeholderCardCount, id: \.self) { _ in
                ContentPosterCard(
                    posterWidth: posterWidth,
                    rate: "8,0",
                    title: placeholderTitle,
                    year: placeholderYear
                )
                .redacted(reason: .placeholder)
                .allowsHitTesting(false)
            }

        case .loaded(let items):
            if items.isEmpty {
                sectionMessageView(message: Text("explore.section.empty"))
            } else {
                ForEach(items) { item in
                    posterCardButton(
                        posterWidth: posterWidth,
                        imageUrl: item.posterURL,
                        rate: item.rate,
                        title: item.title,
                        year: item.year
                    )
                }
            }

        case .failed(let message):
            sectionErrorView(message: message, onRetry: onRetry)
        }
    }

    private func navigateToContentList(title: String, items: [ContentListItem]) {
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
