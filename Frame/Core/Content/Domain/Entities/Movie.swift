//
//  Movie.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import Foundation

struct Movie: Identifiable, Hashable {
    let id: Int
    let title: String
    let overview: String
    let posterPath: String?
    let backdropPath: String?
    let genreIds: [Int]
    let voteAverage: Double
    let releaseDate: String?
}
