//
//  TVSerieDetailDTO+Mapping.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import Foundation

extension TVSerieDetailDTO {
    func toDomain() -> TVSerieDetail {
        let firstYear: String = String(first_air_date?.prefix(4) ?? "")
        let lastYear: String = String(last_air_date?.prefix(4) ?? "")

        return TVSerieDetail(
            imageUrl: poster_path ?? .hyphen,
            voteAverage: vote_average ?? 0.0,
            title: name ?? "",
            genres: (genres ?? []).compactMap { $0.name }.joined(separator: ", "),
            episodeCount: seasons?.first?.episode_count ?? 0,
            releaseDate: "\(firstYear) - \(lastYear)",
            overview: overview ?? "",
            numberOfSeasons: number_of_seasons ?? 0,
            creators: created_by?.compactMap { $0.name }.joined(separator: ", ") ?? .hyphen
        )
    }
}
