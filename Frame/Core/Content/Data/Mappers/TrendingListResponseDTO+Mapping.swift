//
//  TrendingListResponseDTO+Mapping.swift
//  Frame
//
//  Created by Metin Yıldız on 29.12.2026.
//

import Foundation

extension TrendingItemDTO {
    func toDomain() -> TrendingContent? {
        guard let rawType = media_type,
              let mediaType = ContentType(rawValue: rawType) else {
            return nil
        }

        return TrendingContent(
            id: id,
            mediaType: mediaType,
            title: title ?? name ?? "",
            overview: overview ?? "",
            posterPath: poster_path,
            backdropPath: backdrop_path,
            genreIds: genre_ids ?? [],
            voteAverage: vote_average ?? 0,
            releaseDate: release_date ?? first_air_date
        )
    }
}

extension TrendingListResponseDTO {
    func toDomain() -> [TrendingContent] {
        (results ?? []).compactMap { $0.toDomain() }
    }
}
