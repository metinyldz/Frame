//
//  GetTrendingThisWeekUseCase.swift
//  Frame
//
//  Created by Metin Yıldız on 29.12.2026.
//

import Foundation

final class GetTrendingThisWeekUseCase {
    private let repository: TrendingRepository

    init(repository: TrendingRepository) {
        self.repository = repository
    }

    // TODO: (Metin) Accept page and language parameters once pagination and localization are added; the repository currently uses ContentRequestDefaults.
    func execute() async throws -> [TrendingContent] {
        return try await repository.getTrendingThisWeek()
    }
}
