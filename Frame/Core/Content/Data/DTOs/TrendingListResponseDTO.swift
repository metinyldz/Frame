//
//  TrendingListResponseDTO.swift
//  Frame
//
//  Created by Metin Yıldız on 29.12.2026.
//

import Foundation

struct TrendingListResponseDTO: Codable, Hashable {
    var page: Int?
    var results: [TrendingItemDTO]?
    var total_pages: Int?
    var total_results: Int?
}

struct TrendingItemDTO: Codable, Hashable {
    var id: Int
    var media_type: String?
    var title: String?
    var name: String?
    var overview: String?
    var poster_path: String?
    var backdrop_path: String?
    var genre_ids: [Int]?
    var vote_average: Double?
    var release_date: String?
    var first_air_date: String?
}
