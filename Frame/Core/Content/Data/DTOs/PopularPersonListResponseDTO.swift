//
//  PopularPersonListResponseDTO.swift
//  Frame
//
//  Created by Metin Yıldız on 29.12.2026.
//

import Foundation

struct PopularPersonListResponseDTO: Codable, Hashable {
    var page: Int?
    var results: [PopularPersonDTO]?
    var total_pages: Int?
    var total_results: Int?
}

struct PopularPersonDTO: Codable, Hashable {
    var id: Int
    var name: String?
    var profile_path: String?
    var known_for_department: String?
    var known_for: [PopularPersonKnownForDTO]?
}

struct PopularPersonKnownForDTO: Codable, Hashable {
    var id: Int?
    var media_type: String?
    var title: String?
    var name: String?
}
