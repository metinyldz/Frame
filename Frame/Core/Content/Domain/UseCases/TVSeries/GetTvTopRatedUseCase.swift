//
//  GetTvTopRatedUseCase.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import Foundation

final class GetTvTopRatedUseCase {
    private let repository: TVSeriesRepository

    init(repository: TVSeriesRepository) {
        self.repository = repository
    }

    //TODO: (Metin) Pagination ve dil desteği eklenince execute() page ve language parametresi alacak; şu an Repository ContentRequestDefaults'u kullanıyor.
    func execute() async throws -> [TVSeries] {
        return try await repository.getTvTopRated()
    }
}
