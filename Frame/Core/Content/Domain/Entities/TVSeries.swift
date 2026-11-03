//
//  TVSeries.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import Foundation

struct TVSeries: Identifiable, Hashable {
    let id: Int
    let name: String
    let overview: String
    let posterPath: String?
    let backdropPath: String?
    let genreIds: [Int]
    let voteAverage: Double
    let firstAirDate: String?
}
