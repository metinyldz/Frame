//
//  Route.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import Foundation

enum Route: Hashable {
    case contentDetail(title: String, items: String)
    case castDetail
    case contentList(title: String, items: [ContentListItem])
}
