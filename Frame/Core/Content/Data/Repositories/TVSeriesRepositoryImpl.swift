//
//  TVSeriesRepositoryImpl.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import Foundation

final class TVSeriesRepositoryImpl: TVSeriesRepository {
    private let networkManager: NetworkServicing

    init(networkManager: NetworkServicing) {
        self.networkManager = networkManager
    }

    func getTvTopRated() async throws -> [TVSeries] {
        //TODO: (Metin) Dil ve sayfa numarası şu an ContentRequestDefaults'tan sabit geliyor; dil/pagination eklenince parametre olarak alınacak.
        let dto: TvSeriesListResponseDTO = try await networkManager.fetch(
            MovieDbRouter.getTvTopRated(page: ContentRequestDefaults.firstPage, language: ContentRequestDefaults.language),
            expecting: TvSeriesListResponseDTO.self
        )
        return dto.toDomain()
    }

    func getTvSeries() async throws -> [TVSeries] {
        //TODO: (Metin) Dil ve sayfa numarası şu an ContentRequestDefaults'tan sabit geliyor; dil/pagination eklenince parametre olarak alınacak.
        let dto: TvSeriesListResponseDTO = try await networkManager.fetch(
            MovieDbRouter.getPopularTvSeries(page: ContentRequestDefaults.firstPage, language: ContentRequestDefaults.language),
            expecting: TvSeriesListResponseDTO.self
        )
        return dto.toDomain()
    }

    func getTvSerieDetail(id: Int) async throws -> TVSerieDetail {
        //TODO: (Metin) Dil ve sayfa numarası şu an ContentRequestDefaults'tan sabit geliyor; dil/pagination eklenince parametre olarak alınacak.
        let dto: TVSerieDetailDTO = try await networkManager.fetch(
            MovieDbRouter.getTVSerieDetail(id: id, language: ContentRequestDefaults.language),
            expecting: TVSerieDetailDTO.self
        )
        return dto.toDomain()
    }

    func getTvSerieCredit(id: Int) async throws -> [TvSerieCast] {
        //TODO: (Metin) Dil ve sayfa numarası şu an ContentRequestDefaults'tan sabit geliyor; dil/pagination eklenince parametre olarak alınacak.
        let dto: TvSerieCreditsResponseDTO = try await networkManager.fetch(
            MovieDbRouter.getTvSerieCredit(id: id, language: ContentRequestDefaults.language),
            expecting: TvSerieCreditsResponseDTO.self
        )
        return dto.toDomain()
    }

    func getCastPeople(id: Int) async throws -> CastPeople {
        //TODO: (Metin) Dil ve sayfa numarası şu an ContentRequestDefaults'tan sabit geliyor; dil/pagination eklenince parametre olarak alınacak.
        let dto: CastPersonDTO = try await networkManager.fetch(
            MovieDbRouter.getCastPeople(id: id, language: ContentRequestDefaults.language),
            expecting: CastPersonDTO.self
        )
        return dto.toDomain()
    }
}
