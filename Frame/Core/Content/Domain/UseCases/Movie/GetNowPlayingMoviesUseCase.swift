//
//  GetNowPlayingMoviesUseCase.swift
//  Frame
//
//  Created by Metin Yıldız on 29.12.2026.
//

import Foundation

final class GetNowPlayingMoviesUseCase {
    private let repository: MovieRepository

    init(repository: MovieRepository) {
        self.repository = repository
    }

    // TODO: (Metin) Accept page, language, and region parameters once pagination, localization, and region selection are added; the repository currently uses ContentRequestDefaults.
    func execute() async throws -> [Movie] {
        return try await repository.getNowPlayingMovies()
    }
}
