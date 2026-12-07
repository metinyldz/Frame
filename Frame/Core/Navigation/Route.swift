//
//  Route.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import Foundation

enum Route: Hashable {
    case contentDetail
    case castDetail
    case contentList(title: String, items: [ContentListItem])
}
