//
//  TvSeriesListResponseDTO.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import Foundation

struct TvSeriesListResponseDTO: Codable, Hashable {
    var page: Int?
    var results: [TvSeriesDTO]?
}

struct TvSeriesDTO: Codable, Hashable {
    var backdrop_path: String?
    var first_air_date: String?
    var genre_ids: [Int]?
    var id: Int
    var name: String?
    var origin_country: [String]?
    var original_language: String?
    var original_name: String?
    var overview: String?
    var popularity: Double?
    var poster_path: String?
    var vote_average: Double?
    var vote_count: Int?
}
