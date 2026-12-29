//
//  ExploreViewModel.swift
//  Frame
//
//  Created by Metin Yıldız on 7.12.2026.
//

import Combine
import Foundation

@MainActor
final class ExploreViewModel: ObservableObject {
    enum LoadState<Value: Equatable>: Equatable {
        case idle
        case loading
        case loaded(Value)
        case failed(String)

        var isLoaded: Bool {
            if case .loaded = self {
                return true
            }
            return false
        }
    }

    struct PersonItem: Identifiable, Equatable, Hashable {
        let id: Int
        let name: String
        let knownFor: String
        let profileImageURL: URL?
    }

    enum Section: CaseIterable, Sendable {
        case trendingThisWeek
        case popularMovies
        case popularSeries
        case popularActors
        case nowPlayingMovies
        case topRatedMovies
    }

    private enum FetchMode: Sendable {
        case initial
        case refresh
        case retry
    }

    @Published private(set) var trendingThisWeekState: LoadState<[ContentListItem]> = .idle
    @Published private(set) var popularMoviesState: LoadState<[ContentListItem]> = .idle
    @Published private(set) var popularSeriesState: LoadState<[ContentListItem]> = .idle
    @Published private(set) var popularActorsState: LoadState<[PersonItem]> = .idle
    @Published private(set) var nowPlayingMoviesState: LoadState<[ContentListItem]> = .idle
    @Published private(set) var topRatedMoviesState: LoadState<[ContentListItem]> = .idle

    private let getTrendingThisWeekUseCase: GetTrendingThisWeekUseCase
    private let getPopularMoviesUseCase: GetPopularMoviesUseCase
    private let getTvSeriesUseCase: GetTvSeriesUseCase
    private let getPopularPeopleUseCase: GetPopularPeopleUseCase
    private let getNowPlayingMoviesUseCase: GetNowPlayingMoviesUseCase
    private let getTopRatedMoviesUseCase: GetTopRatedMoviesUseCase

    private var activeFetches: Set<Section> = []

    init(
        getTrendingThisWeekUseCase: GetTrendingThisWeekUseCase,
        getPopularMoviesUseCase: GetPopularMoviesUseCase,
        getTvSeriesUseCase: GetTvSeriesUseCase,
        getPopularPeopleUseCase: GetPopularPeopleUseCase,
        getNowPlayingMoviesUseCase: GetNowPlayingMoviesUseCase,
        getTopRatedMoviesUseCase: GetTopRatedMoviesUseCase
    ) {
        self.getTrendingThisWeekUseCase = getTrendingThisWeekUseCase
        self.getPopularMoviesUseCase = getPopularMoviesUseCase
        self.getTvSeriesUseCase = getTvSeriesUseCase
        self.getPopularPeopleUseCase = getPopularPeopleUseCase
        self.getNowPlayingMoviesUseCase = getNowPlayingMoviesUseCase
        self.getTopRatedMoviesUseCase = getTopRatedMoviesUseCase
    }

    func loadAll() async {
        await performAll(.initial)
    }

    func refreshAll() async {
        await performAll(.refresh)
    }

    func retry(_ section: Section) async {
        await perform(.retry, for: section)
    }

    // MARK: - Fetch Pipeline

    private func performAll(_ mode: FetchMode) async {
        await withTaskGroup(of: Void.self) { group in
            for section in Section.allCases {
                group.addTask {
                    await self.perform(mode, for: section)
                }
            }
        }
    }

    private func perform(_ mode: FetchMode, for section: Section) async {
        switch section {
        case .trendingThisWeek:
            await runFetch(section, state: \.trendingThisWeekState, mode: mode) {
                try await self.getTrendingThisWeekUseCase.execute().map(ContentListItem.init)
            }
        case .popularMovies:
            await runFetch(section, state: \.popularMoviesState, mode: mode) {
                try await self.getPopularMoviesUseCase.execute().map(ContentListItem.init)
            }
        case .popularSeries:
            await runFetch(section, state: \.popularSeriesState, mode: mode) {
                try await self.getTvSeriesUseCase.execute().map(ContentListItem.init)
            }
        case .popularActors:
            await runFetch(section, state: \.popularActorsState, mode: mode) {
                try await self.getPopularPeopleUseCase.execute().map(PersonItem.init)
            }
        case .nowPlayingMovies:
            await runFetch(section, state: \.nowPlayingMoviesState, mode: mode) {
                try await self.getNowPlayingMoviesUseCase.execute().map(ContentListItem.init)
            }
        case .topRatedMovies:
            await runFetch(section, state: \.topRatedMoviesState, mode: mode) {
                try await self.getTopRatedMoviesUseCase.execute().map(ContentListItem.init)
            }
        }
    }

    private func runFetch<Item: Equatable>(
        _ section: Section,
        state keyPath: ReferenceWritableKeyPath<ExploreViewModel, LoadState<[Item]>>,
        mode: FetchMode,
        operation: () async throws -> [Item]
    ) async {
        if mode == .initial, self[keyPath: keyPath].isLoaded {
            return
        }

        guard activeFetches.insert(section).inserted else { return }
        defer { activeFetches.remove(section) }

        let showsLoadingState = mode != .refresh || !self[keyPath: keyPath].isLoaded
        if showsLoadingState {
            self[keyPath: keyPath] = .loading
        }

        do {
            let items = try await operation()
            self[keyPath: keyPath] = .loaded(items)
        } catch is CancellationError {
            if case .loading = self[keyPath: keyPath] {
                self[keyPath: keyPath] = .idle
            }
        } catch NetworkError.cancelled {
            if case .loading = self[keyPath: keyPath] {
                self[keyPath: keyPath] = .idle
            }
        } catch {
            self[keyPath: keyPath] = .failed(error.localizedDescription)
        }
    }
}

extension ExploreViewModel.LoadState where Value: ExpressibleByArrayLiteral {
    var items: Value {
        if case .loaded(let items) = self {
            return items
        }
        return []
    }
}

// MARK: - Mapping

private extension ExploreViewModel.PersonItem {
    init(_ person: PopularPerson) {
        let knownForText = person.knownForTitles.isEmpty
            ? (person.knownForDepartment ?? "")
            : person.knownForTitles.joined(separator: ", ")

        self.init(
            id: person.id,
            name: person.name,
            knownFor: knownForText,
            profileImageURL: APIConfig.posterImageURL(path: person.profilePath)
        )
    }
}
