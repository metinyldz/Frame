//
//  MovieListResponseDTO.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import Foundation

struct MovieListResponseDTO: Codable, Hashable {
    var page: Int?
    var results: [MovieDTO]?
    var total_pages: Int?
    var total_results: Int?
}

struct MovieDTO: Codable, Hashable {
    var adult: Bool?
    var backdrop_path: String?
    var genre_ids: [Int]?
    var id: Int
    var original_language: String?
    var original_title: String?
    var overview: String?
    var popularity: Double?
    var poster_path: String?
    var release_date: String?
    var title: String?
    var video: Bool?
    var vote_average: Double?
    var vote_count: Int?
}
