//
//  MovieDbRouter.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import Foundation
// TODO: İsmi değiştir.
enum MovieDbRouter: Endpoint {

    //MARK: - Movies -
    case getTopRatedMovies(page: Int, language: String)
    case getPopularMovies(page: Int, language: String)
    case getMovieDetail(id: Int, language: String)

    //MARK: - TV Series -
    case getTvTopRated(page: Int, language: String)
    case getPopularTvSeries(page: Int, language: String)
    case getTVSerieDetail(id: Int, language: String)
    case getTvSerieCredit(id: Int, language: String)
    case getCastPeople(id: Int, language: String)

    //MARK: - Search -
    case searchMulti(page: Int, language: String, query: String)

    var path: String {
        switch self {
        case .getTopRatedMovies:
            return "/movie/top_rated"
        case .getPopularMovies:
            return "/movie/popular"
        case .getMovieDetail(let id, _):
            return "/movie/\(id)"
        case .getTvTopRated:
            return "/tv/top_rated"
        case .getPopularTvSeries:
            return "/tv/popular"
        case .getTVSerieDetail(let id, _):
            return "/tv/\(id)"
        case .getTvSerieCredit(let id, _):
            return "/tv/\(id)/credits"
        case .getCastPeople(let id, _):
            return "/person/\(id)"
        case .searchMulti:
            return "/search/multi"
        }
    }

    var queryItems: [URLQueryItem] {
        switch self {
        case let .getTopRatedMovies(page, language),
             let .getPopularMovies(page, language),
             let .getTvTopRated(page, language),
             let .getPopularTvSeries(page, language):
            return pagedItems(page: page, language: language)

        case let .getMovieDetail(_, language),
             let .getTVSerieDetail(_, language),
             let .getTvSerieCredit(_, language),
             let .getCastPeople(_, language):
            return [URLQueryItem(name: "language", value: language)]

        case let .searchMulti(page, language, query):
            return pagedItems(page: page, language: language)
                + [URLQueryItem(name: "query", value: query)]
        }
    }

    private func pagedItems(page: Int, language: String) -> [URLQueryItem] {
        [
            URLQueryItem(name: "language", value: language),
            URLQueryItem(name: "page", value: String(page))
        ]
    }
}
