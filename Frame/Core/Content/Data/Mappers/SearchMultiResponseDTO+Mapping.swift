//
//  SearchMultiResponseDTO+Mapping.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import Foundation

extension SearchMultiResponseDTO {
    func toDomain() -> [SearchMultiContent] {
        var content: [SearchMultiContent] = []

        for result in results {
            guard let posterPath = result.poster_path,
                  let name = result.name,
                  let genreIds = result.genre_ids else { continue }
            let searchMultiContent = SearchMultiContent(
                id: result.id,
                posterPath: APIConfig.posterURL(path: posterPath),
                name: name,
                genres: MovieGenre.displayText(for: genreIds),
                mediaType: result.media_type
            )
            content.append(searchMultiContent)
        }
        return content
    }
}
