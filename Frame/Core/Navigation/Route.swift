//
//  Route.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import Foundation

enum Route: Hashable {
    case contentDetail(title: String, items: String)
    case castDetail(id: Int = 0, name: String? = nil)
    case contentList(title: String, items: [ContentListItem]? = nil)
    case suggestion
}
