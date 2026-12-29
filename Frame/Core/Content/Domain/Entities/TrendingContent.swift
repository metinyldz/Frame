//
//  TrendingContent.swift
//  Frame
//
//  Created by Metin Yıldız on 29.12.2026.
//

import Foundation

struct TrendingContent: Identifiable, Hashable {
    let id: Int
    let mediaType: ContentType
    let title: String
    let overview: String
    let posterPath: String?
    let backdropPath: String?
    let genreIds: [Int]
    let voteAverage: Double
    let releaseDate: String?
}
