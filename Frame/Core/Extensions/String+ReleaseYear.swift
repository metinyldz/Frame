//
//  String+ReleaseYear.swift
//  Frame
//
//  Created by Metin Yıldız on 29.12.2026.
//

import Foundation

extension String {
    var releaseYear: String {
        guard count >= 4 else { return "" }
        return String(prefix(4))
    }
}

extension Optional where Wrapped == String {
    var releaseYear: String {
        self?.releaseYear ?? ""
    }
}
