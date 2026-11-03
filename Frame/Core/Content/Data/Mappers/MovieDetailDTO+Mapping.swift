//
//  MovieDetailDTO+Mapping.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import Foundation

extension MovieDetailDTO {
    func toDomain() -> MovieDetail {
        let genres: [String] = self.genres?.compactMap { $0.name } ?? []
        return MovieDetail(
            imageUrl: poster_path,
            voteAverage: vote_average,
            title: title,
            genres: genres,
            runtime: runtime,
            releaseDate: release_date,
            overview: overview
        )
    }
}
