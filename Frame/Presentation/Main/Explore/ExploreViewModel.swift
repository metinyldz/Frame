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
            ContentListItem(id: 0, rate: "8,0", title: "Kum Saati", year: "2026"),
            ContentListItem(id: 1, rate: "8,2", title: "Yörünge", year: "2026"),
            ContentListItem(id: 2, rate: "7,8", title: "Derin Mavi", year: "2025"),
            ContentListItem(id: 3, rate: "7,5", title: "Kayıp Şehir", year: "2025"),
            ContentListItem(id: 4, rate: "8,4", title: "Son Fener", year: "2025"),
            ContentListItem(id: 5, rate: "7,9", title: "Kuzey Hattı", year: "2025")
        ]
    }
}
