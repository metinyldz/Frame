//
//  ContentListItem.swift
//  Frame
//
//  Created by Metin Yıldız on 7.12.2026.
//

import Foundation

struct ContentListItem: Identifiable, Hashable {
    let id: Int
    let rate: String
    let title: String
    let year: String
    let posterURL: URL?

    init(
        id: Int,
        rate: String,
        title: String,
        year: String,
        posterURL: URL? = nil
    ) {
        self.id = id
        self.rate = rate
        self.title = title
        self.year = year
        self.posterURL = posterURL
    }
}

extension ContentListItem {
    init(_ content: TrendingContent) {
        self.init(
            id: content.id,
            title: content.title,
            voteAverage: content.voteAverage,
            releaseDate: content.releaseDate,
            posterPath: content.posterPath
        )
    }

    init(_ movie: Movie) {
        self.init(
            id: movie.id,
            title: movie.title,
            voteAverage: movie.voteAverage,
            releaseDate: movie.releaseDate,
            posterPath: movie.posterPath
        )
    }

    init(_ series: TVSeries) {
        self.init(
            id: series.id,
            title: series.name,
            voteAverage: series.voteAverage,
            releaseDate: series.firstAirDate,
            posterPath: series.posterPath
        )
    }

    private init(
        id: Int,
        title: String,
        voteAverage: Double,
        releaseDate: String?,
        posterPath: String?
    ) {
        self.init(
            id: id,
            rate: voteAverage.formattedRating,
            title: title,
            year: releaseDate.releaseYear,
            posterURL: APIConfig.posterImageURL(path: posterPath)
        )
    }
}

extension ContentListItem {
    static let mockItems: [ContentListItem] = [
        ContentListItem(id: 0, rate: "8,0", title: "Kum Saati", year: "2026"),
        ContentListItem(id: 1, rate: "8,2", title: "Yörünge", year: "2026"),
        ContentListItem(id: 2, rate: "7,8", title: "Derin Mavi", year: "2025"),
        ContentListItem(id: 3, rate: "7,5", title: "Kayıp Şehir", year: "2025"),
        ContentListItem(id: 4, rate: "8,4", title: "Son Fener", year: "2025"),
        ContentListItem(id: 5, rate: "7,9", title: "Kuzey Hattı", year: "2025")
    ]
}
