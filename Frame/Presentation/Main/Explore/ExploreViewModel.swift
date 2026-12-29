//
//  ExploreViewModel.swift
//  Frame
//
//  Created by Metin Yıldız on 7.12.2026.
//

import Combine
import Foundation

final class ExploreViewModel: ObservableObject {
    // Bu Haftanın Trendleri: /trending/all/week
    // Popüler Filmler: /movie/popular
    // Popüler Diziler: /tv/popular
    // Popüler Oyuncular: /person/popular
    // Vizyondakiler: /movie/now_playing?region=TR
    // En Yüksek Puanlılar: /movie/top_rated
    func makeMockContentListItems() -> [ContentListItem] {
        [
            ContentListItem(id: 0, rate: "8,0", title: "Kum Saati", year: "2026"),
            ContentListItem(id: 1, rate: "8,2", title: "Yörünge", year: "2026"),
            ContentListItem(id: 2, rate: "7,8", title: "Derin Mavi", year: "2025"),
            ContentListItem(id: 3, rate: "7,5", title: "Kayıp Şehir", year: "2025"),
            ContentListItem(id: 4, rate: "8,4", title: "Son Fener", year: "2025"),
            ContentListItem(id: 5, rate: "7,9", title: "Kuzey Hattı", year: "2025")
        ]
    }
}
