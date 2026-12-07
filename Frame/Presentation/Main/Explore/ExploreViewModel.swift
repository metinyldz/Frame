//
//  ExploreViewModel.swift
//  Frame
//
//  Created by Metin Yıldız on 7.12.2026.
//

import Combine
import Foundation

final class ExploreViewModel: ObservableObject {
    func makeMockContentListItems() -> [ContentListItem] {
        [
            ContentListItem(id: 0, title: "Kum Saati", year: "2026"),
            ContentListItem(id: 1, title: "Yörünge", year: "2026"),
            ContentListItem(id: 2, title: "Derin Mavi", year: "2025"),
            ContentListItem(id: 3, title: "Kayıp Şehir", year: "2025"),
            ContentListItem(id: 4, title: "Son Fener", year: "2025"),
            ContentListItem(id: 5, title: "Kuzey Hattı", year: "2025")
        ]
    }
}
