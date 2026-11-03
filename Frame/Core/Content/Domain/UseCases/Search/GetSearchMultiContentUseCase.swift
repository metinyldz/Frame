//
//  GetSearchMultiContentUseCase.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import Foundation

final class GetSearchMultiContentUseCase {
    private let repository: SearchRepository

    init(repository: SearchRepository) {
        self.repository = repository
    }

    //TODO: (Metin) Pagination ve dil desteği eklenince execute() page ve language parametresi alacak; şu an Repository ContentRequestDefaults'u kullanıyor.
    func execute(query: String) async throws -> [SearchMultiContent] {
        return try await repository.getSearchMultiContent(query: query)
    }
}
