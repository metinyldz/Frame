//
//  TvSeriesListResponseDTO+Mapping.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import Foundation

extension TvSeriesDTO {
    func toDomain() -> TVSeries {
        TVSeries(
            id: id,
            name: name ?? "",
            overview: overview ?? "",
            posterPath: poster_path,
            backdropPath: backdrop_path,
            genreIds: genre_ids ?? [],
            voteAverage: vote_average ?? 0,
            firstAirDate: first_air_date
        )
    }
}

extension TvSeriesListResponseDTO {
    func toDomain() -> [TVSeries] {
        (results ?? []).map { $0.toDomain() }
    }
}
