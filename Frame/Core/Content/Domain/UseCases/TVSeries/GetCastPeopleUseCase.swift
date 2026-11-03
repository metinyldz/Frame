//
//  GetCastPeopleUseCase.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import Foundation

final class GetCastPeopleUseCase {
    private let repository: TVSeriesRepository

    init(repository: TVSeriesRepository) {
        self.repository = repository
    }

    //TODO: (Metin) Dil desteği eklenince execute() language parametresi alacak; şu an Repository ContentRequestDefaults'u kullanıyor.
    func execute(id: Int) async throws -> CastPeople {
        return try await repository.getCastPeople(id: id)
    }
}
