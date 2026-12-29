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
    }

    // Bu Haftanın Trendleri: /trending/all/week
    // Popüler Filmler: /movie/popular
    // Popüler Diziler: /tv/popular
    // Popüler Oyuncular: /person/popular
    // Vizyondakiler: /movie/now_playing?region=TR
    // En Yüksek Puanlılar: /movie/top_rated

    @Published private(set) var popularMoviesState: LoadState<[ContentListItem]> = .idle

    var popularMovies: [ContentListItem] {
        if case .loaded(let items) = popularMoviesState {
            return items
        }
        return []
    }

    private let getPopularMoviesUseCase: GetPopularMoviesUseCase
    private var isFetchingPopularMovies = false

    init(getPopularMoviesUseCase: GetPopularMoviesUseCase) {
        self.getPopularMoviesUseCase = getPopularMoviesUseCase
    }

    func loadPopularMovies() async {
        if case .loaded = popularMoviesState {
            return
        }
        await fetchPopularMovies(showsLoadingState: true)
    }

    func refreshPopularMovies() async {
        let hasLoadedItems: Bool
        if case .loaded = popularMoviesState {
            hasLoadedItems = true
        } else {
            hasLoadedItems = false
        }
        await fetchPopularMovies(showsLoadingState: !hasLoadedItems)
    }

    func retryPopularMovies() async {
        await fetchPopularMovies(showsLoadingState: true)
    }

    private func fetchPopularMovies(showsLoadingState: Bool) async {
        guard !isFetchingPopularMovies else { return }
        isFetchingPopularMovies = true
        defer { isFetchingPopularMovies = false }

        if showsLoadingState {
            popularMoviesState = .loading
        }

        do {
            let movies = try await getPopularMoviesUseCase.execute()
            popularMoviesState = .loaded(movies.map(Self.mapToContentListItem))
        } catch is CancellationError {
            resetLoadingStateIfNeeded()
        } catch NetworkError.cancelled {
            resetLoadingStateIfNeeded()
        } catch {
            popularMoviesState = .failed(error.localizedDescription)
        }
    }

    private func resetLoadingStateIfNeeded() {
        if case .loading = popularMoviesState {
            popularMoviesState = .idle
        }
    }

    private static func mapToContentListItem(_ movie: Movie) -> ContentListItem {
        ContentListItem(
            id: movie.id,
            rate: movie.voteAverage.formattedRating,
            title: movie.title,
            year: movie.releaseDate.releaseYear,
            posterURL: APIConfig.posterImageURL(path: movie.posterPath)
        )
    }
}
