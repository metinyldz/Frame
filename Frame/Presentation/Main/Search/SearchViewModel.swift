//
//  SearchViewModel.swift
//  Frame
//
//  Created by Metin Yıldız on 26.12.2026.
//

import Combine
import Foundation

enum SearchResultType: Hashable {
    case movie
    case tv
    case person
}

struct SearchResultItem: Identifiable, Hashable {
    let id: Int
    let type: SearchResultType
    let title: String
    let subtitle: String
    let rate: String?
}

final class SearchViewModel: ObservableObject {
    // Tümü: /search/multi?query=
    // Filmler: /search/movie?query=
    // Diziler: /search/tv?query=
    // Oyuncular: /search/person?query=
    func makeMockSearchResults() -> [SearchResultItem] {
        [
            SearchResultItem(
                id: 0,
                type: .movie,
                title: "Son Fener",
                subtitle: "Film · 2025 · Gizem, Gerilim",
                rate: "7,9"
            ),
            SearchResultItem(
                id: 1,
                type: .tv,
                title: "Sonbahar Mektupları",
                subtitle: "Dizi · 2026 · Romantik, Dram",
                rate: "8,2"
            ),
            SearchResultItem(
                id: 2,
                type: .person,
                title: "Sonat Demir",
                subtitle: "Oyuncu · Kum Saati, Yörünge",
                rate: nil
            )
        ]
    }
}
