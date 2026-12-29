//
//  AppDependencies.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import Foundation

/// Composition root. Build an instance with a different `NetworkServicing` (e.g. a mock) for
/// tests and previews; the app itself uses `AppDependencies.live`.
@MainActor
final class AppDependencies {
    static let live = AppDependencies(
        networkManager: NetworkManager(
            client: RetryingHTTPClient(base: URLSession.shared)
        )
    )

    // MARK: - Network
    let networkManager: NetworkServicing

    // MARK: - Movies
    let movieRepository: MovieRepository
    let getTopRatedMoviesUseCase: GetTopRatedMoviesUseCase
    let getPopularMoviesUseCase: GetPopularMoviesUseCase
    let getNowPlayingMoviesUseCase: GetNowPlayingMoviesUseCase
    let getMovieDetailUseCase: GetMovieDetailUseCase

    // MARK: - Trending
    let trendingRepository: TrendingRepository
    let getTrendingThisWeekUseCase: GetTrendingThisWeekUseCase

    // MARK: - People
    let personRepository: PersonRepository
    let getPopularPeopleUseCase: GetPopularPeopleUseCase

    // MARK: - TV Series
    let tvSeriesRepository: TVSeriesRepository
    let getTvTopRatedUseCase: GetTvTopRatedUseCase
    let getTvSeriesUseCase: GetTvSeriesUseCase
    let getTvSerieDetailUseCase: GetTvSerieDetailUseCase
    let getTvSerieCreditUseCase: GetTvSerieCreditUseCase
    let getCastPeopleUseCase: GetCastPeopleUseCase

    // MARK: - Search
    let searchRepository: SearchRepository
    let getSearchMultiContentUseCase: GetSearchMultiContentUseCase

    init(networkManager: NetworkServicing) {
        self.networkManager = networkManager

        movieRepository = MovieRepositoryImpl(networkManager: networkManager)
        getTopRatedMoviesUseCase = GetTopRatedMoviesUseCase(repository: movieRepository)
        getPopularMoviesUseCase = GetPopularMoviesUseCase(repository: movieRepository)
        getNowPlayingMoviesUseCase = GetNowPlayingMoviesUseCase(repository: movieRepository)
        getMovieDetailUseCase = GetMovieDetailUseCase(repository: movieRepository)

        trendingRepository = TrendingRepositoryImpl(networkManager: networkManager)
        getTrendingThisWeekUseCase = GetTrendingThisWeekUseCase(repository: trendingRepository)

        personRepository = PersonRepositoryImpl(networkManager: networkManager)
        getPopularPeopleUseCase = GetPopularPeopleUseCase(repository: personRepository)

        tvSeriesRepository = TVSeriesRepositoryImpl(networkManager: networkManager)
        getTvTopRatedUseCase = GetTvTopRatedUseCase(repository: tvSeriesRepository)
        getTvSeriesUseCase = GetTvSeriesUseCase(repository: tvSeriesRepository)
        getTvSerieDetailUseCase = GetTvSerieDetailUseCase(repository: tvSeriesRepository)
        getTvSerieCreditUseCase = GetTvSerieCreditUseCase(repository: tvSeriesRepository)
        getCastPeopleUseCase = GetCastPeopleUseCase(repository: tvSeriesRepository)

        searchRepository = SearchRepositoryImpl(networkManager: networkManager)
        getSearchMultiContentUseCase = GetSearchMultiContentUseCase(repository: searchRepository)
    }
}
