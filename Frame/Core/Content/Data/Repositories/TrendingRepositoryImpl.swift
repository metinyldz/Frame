//
//  TrendingRepositoryImpl.swift
//  Frame
//
//  Created by Metin Yıldız on 29.12.2026.
//

import Foundation

final class TrendingRepositoryImpl: TrendingRepository {
    private let networkManager: NetworkServicing

    init(networkManager: NetworkServicing) {
        self.networkManager = networkManager
    }

    func getTrendingThisWeek() async throws -> [TrendingContent] {
        // TODO: (Metin) Language and page currently come from ContentRequestDefaults; accept them as parameters once localization and pagination are added.
        let dto: TrendingListResponseDTO = try await networkManager.fetch(
            MovieDbRouter.getTrendingAllWeek(
                page: ContentRequestDefaults.firstPage,
                language: ContentRequestDefaults.language
            ),
            expecting: TrendingListResponseDTO.self
        )
        return dto.toDomain()
    }
}
