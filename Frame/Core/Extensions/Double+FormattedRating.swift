//
//  Double+FormattedRating.swift
//  Frame
//
//  Created by Metin Yıldız on 29.12.2026.
//

import Foundation

extension Double {
    var formattedRating: String {
        guard self > 0 else { return "" }
        return formatted(.number.precision(.fractionLength(1)))
    }
}
