//
//  MovieRepositoryImpl.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import Foundation

final class MovieRepositoryImpl: MovieRepository {
    private let networkManager: NetworkServicing

    init(networkManager: NetworkServicing) {
        self.networkManager = networkManager
    }

    func getTopRatedMovies() async throws -> [Movie] {
        //TODO: (Metin) Dil ve sayfa numarası şu an ContentRequestDefaults'tan sabit geliyor; dil/pagination eklenince parametre olarak alınacak.
        let dto: MovieListResponseDTO = try await networkManager.fetch(
            MovieDbRouter.getTopRatedMovies(page: ContentRequestDefaults.firstPage, language: ContentRequestDefaults.language),
            expecting: MovieListResponseDTO.self
        )
        return dto.toDomain()
    }

    func getPopularMovies() async throws -> [Movie] {
        //TODO: (Metin) Dil ve sayfa numarası şu an ContentRequestDefaults'tan sabit geliyor; dil/pagination eklenince parametre olarak alınacak.
        let dto: MovieListResponseDTO = try await networkManager.fetch(
            MovieDbRouter.getPopularMovies(page: ContentRequestDefaults.firstPage, language: ContentRequestDefaults.language),
            expecting: MovieListResponseDTO.self
        )
        return dto.toDomain()
    }

    func getNowPlayingMovies() async throws -> [Movie] {
        // TODO: (Metin) Language, page, and region currently come from ContentRequestDefaults; accept them as parameters once localization, pagination, and region selection are added.
        let dto: MovieListResponseDTO = try await networkManager.fetch(
            MovieDbRouter.getNowPlayingMovies(
                page: ContentRequestDefaults.firstPage,
                language: ContentRequestDefaults.language,
                region: ContentRequestDefaults.region
            ),
            expecting: MovieListResponseDTO.self
        )
        return dto.toDomain()
    }

    func getMovieDetail(id: Int) async throws -> MovieDetail {
        //TODO: (Metin) Dil ve sayfa numarası şu an ContentRequestDefaults'tan sabit geliyor; dil/pagination eklenince parametre olarak alınacak.
        let dto: MovieDetailDTO = try await networkManager.fetch(
            MovieDbRouter.getMovieDetail(id: id, language: ContentRequestDefaults.language),
            expecting: MovieDetailDTO.self
        )
        return dto.toDomain()
    }
}
