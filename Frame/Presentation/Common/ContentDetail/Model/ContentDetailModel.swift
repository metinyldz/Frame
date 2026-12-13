//
//  ContentDetailModel.swift
//  Frame
//
//  Created by Metin Yıldız on 13.12.2026.
//

import Foundation

struct ContentDetailCastItem: Identifiable, Hashable {
    let id: Int
    let name: String
    let character: String
    let profileImageURL: URL?

    init(
        id: Int,
        name: String,
        character: String,
        profileImageURL: URL? = nil
    ) {
        self.id = id
        self.name = name
        self.character = character
        self.profileImageURL = profileImageURL
    }
}

struct ContentDetailUIModel: Hashable {
    let id: Int
    let title: String
    let releaseYear: String
    let runtimeText: String
    let voteAverageText: String
    let backdropURL: URL?
    let posterURL: URL?
    let genres: [String]
    let overview: String
    let cast: [ContentDetailCastItem]
    let similarItems: [ContentListItem]
}
