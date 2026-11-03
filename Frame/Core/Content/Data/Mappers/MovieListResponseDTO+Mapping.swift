//
//  MovieListResponseDTO+Mapping.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import Foundation

extension MovieDTO {
    func toDomain() -> Movie {
        Movie(
            id: id,
            title: title ?? "",
            overview: overview ?? "",
            posterPath: poster_path,
            backdropPath: backdrop_path,
            genreIds: genre_ids ?? [],
            voteAverage: vote_average ?? 0,
            releaseDate: release_date
        )
    }
}

extension MovieListResponseDTO {
    func toDomain() -> [Movie] {
        (results ?? []).map { $0.toDomain() }
    }
}
