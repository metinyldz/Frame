//
//  GetPopularPeopleUseCase.swift
//  Frame
//
//  Created by Metin Yıldız on 29.12.2026.
//

import Foundation

final class GetPopularPeopleUseCase {
    private let repository: PersonRepository

    init(repository: PersonRepository) {
        self.repository = repository
    }

    // TODO: (Metin) Accept page and language parameters once pagination and localization are added; the repository currently uses ContentRequestDefaults.
    func execute() async throws -> [PopularPerson] {
        return try await repository.getPopularPeople()
    }
}
