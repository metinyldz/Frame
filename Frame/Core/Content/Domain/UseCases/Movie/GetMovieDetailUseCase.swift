//
//  GetMovieDetailUseCase.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import Foundation

final class GetMovieDetailUseCase {
    private let repository: MovieRepository

    init(repository: MovieRepository) {
        self.repository = repository
    }

    //TODO: (Metin) Dil desteği eklenince execute() language parametresi alacak; şu an Repository ContentRequestDefaults'u kullanıyor.
    func execute(id: Int) async throws -> MovieDetail {
        return try await repository.getMovieDetail(id: id)
    }
}
