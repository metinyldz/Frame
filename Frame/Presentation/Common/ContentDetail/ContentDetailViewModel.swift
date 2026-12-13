//
//  ContentDetailViewModel.swift
//  Frame
//
//  Created by Metin Yıldız on 13.12.2026.
//

import Foundation
import Observation

@MainActor
@Observable
final class ContentDetailViewModel {
    private(set) var content: ContentDetailUIModel
    private(set) var isFavorite: Bool = false
    private(set) var isOverviewExpanded: Bool = false

    init(year: String? = nil, duration: String? = nil) {
        self.content = Self.makeMockContent(year: year, duration: duration)
    }

    func toggleFavorite() {
        isFavorite.toggle()
    }

    func toggleOverview() {
        isOverviewExpanded.toggle()
    }

    private static func makeMockContent(
        year: String?,
        duration: String?
    ) -> ContentDetailUIModel {
        ContentDetailUIModel(
            id: 0,
            title: "Kum Saati",
            releaseYear: year ?? "2026",
            runtimeText: duration ?? "2 sa 18 dk",
            voteAverageText: "8,4",
            backdropURL: nil,
            posterURL: nil,
            genres: ["Bilim Kurgu", "Macera"],
            overview: "Çölün ortasında zamanı durduran bir kum saati bulan genç haritacı Mira, kaybolan kervanların izini sürerken bin yıllık bir sırrın parçası olduğunu keşfeder. Zaman daraldıkça geçmiş ile gelecek arasındaki sınır bulanıklaşır.",
            cast: [
                ContentDetailCastItem(id: 0, name: "Deniz Arslan", character: "Mira"),
                ContentDetailCastItem(id: 1, name: "Kerem Yalçın", character: "Tarık"),
                ContentDetailCastItem(id: 2, name: "Lena Hartmann", character: "Dr. Vogel"),
                ContentDetailCastItem(id: 3, name: "Selim Öz", character: "Kaptan Rıza")
            ],
            similarItems: [
                ContentListItem(id: 1, rate: "8,0", title: "Yörünge", year: "2026"),
                ContentListItem(id: 2, rate: "8,1", title: "Derin Mavi", year: "2025"),
                ContentListItem(id: 3, rate: "7,7", title: "Kayıp Şehir", year: "2025")
            ]
        )
    }
}
