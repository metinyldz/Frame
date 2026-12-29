//
//  PersonRepositoryImpl.swift
//  Frame
//
//  Created by Metin Yıldız on 29.12.2026.
//

import Foundation

final class PersonRepositoryImpl: PersonRepository {
    private let networkManager: NetworkServicing

    init(networkManager: NetworkServicing) {
        self.networkManager = networkManager
    }

    func getPopularPeople() async throws -> [PopularPerson] {
        // TODO: (Metin) Language and page currently come from ContentRequestDefaults; accept them as parameters once localization and pagination are added.
        let dto: PopularPersonListResponseDTO = try await networkManager.fetch(
            MovieDbRouter.getPopularPeople(
                page: ContentRequestDefaults.firstPage,
                language: ContentRequestDefaults.language
            ),
            expecting: PopularPersonListResponseDTO.self
        )
        return dto.toDomain()
    }
}
