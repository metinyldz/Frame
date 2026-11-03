//
//  GetTopRatedMoviesUseCase.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import Foundation

final class GetTopRatedMoviesUseCase {
    private let repository: MovieRepository

    init(repository: MovieRepository) {
        self.repository = repository
    }

    //TODO: (Metin) Pagination ve dil desteği eklenince execute() page ve language parametresi alacak; şu an Repository ContentRequestDefaults'u kullanıyor.
    func execute() async throws -> [Movie] {
        return try await repository.getTopRatedMovies()
    }
}
