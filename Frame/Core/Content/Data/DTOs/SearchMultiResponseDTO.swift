//
//  SearchMultiResponseDTO.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import Foundation

struct SearchMultiResponseDTO: Codable, Hashable {
    let page: Int
    let results: [SearchMultiResultDTO]
    let total_results, total_pages: Int
}

// MARK: - Result
struct SearchMultiResultDTO: Codable, Hashable {
    let poster_path: String?
    let popularity: Double
    let id: Int
    let overview: String?
    let backdrop_path: String?
    let vote_average: Double?
    let media_type: String
    let first_air_date: String?
    let origin_country: [String]?
    let genre_ids: [Int]?
    let original_language: String?
    let vote_count: Int?
    let name, original_name: String?
    let adult: Bool?
    let release_date, original_title, title: String?
    let video: Bool?
    let profile_path: String?
    let known_for: [SearchMultiResultDTO]?
}
