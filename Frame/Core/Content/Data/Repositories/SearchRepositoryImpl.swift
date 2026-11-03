//
//  SearchRepositoryImpl.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import Foundation

final class SearchRepositoryImpl: SearchRepository {

    private let networkManager: NetworkServicing

    init(networkManager: NetworkServicing) {
        self.networkManager = networkManager
    }

    func getSearchMultiContent(query: String) async throws -> [SearchMultiContent] {
        //TODO: (Metin) Dil ve sayfa numarası şu an ContentRequestDefaults'tan sabit geliyor; dil/pagination eklenince parametre olarak alınacak.
        let dto: SearchMultiResponseDTO = try await networkManager.fetch(
            MovieDbRouter.searchMulti(page: ContentRequestDefaults.firstPage, language: ContentRequestDefaults.language, query: query),
            expecting: SearchMultiResponseDTO.self
        )
        return dto.toDomain()
    }
}
