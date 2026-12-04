//
//  ContentPosterCard.swift
//  Frame
//
//  Created by Metin Yıldız on 4.12.2026.
//

import SwiftUI

struct ContentPosterCard: View {
    private var posterSize: CGSize {
        CGSize(width: posterWidth, height: posterWidth / Constants.Size.posterAspectRatio)
    }
    
    var posterWidth: CGFloat
    var imageUrl: URL?
    var title: String
    var year: String
    
    var body: some View {
        VStack(spacing: Constants.Spacing.xs) {
            Rectangle() // TODO: Add image
                .frame(width: posterSize.width, height: posterSize.height)
                .roundedCorners(Constants.CornerRadius.poster)
            
            Text(title)
                .font(AppFont.headline.font)
                .frame(maxWidth: .infinity, alignment: .leading)
                .foregroundStyle(AppColor.text.textPrimary)
            
            Text(year)
                .font(AppFont.footnote.font)
                .frame(maxWidth: .infinity, alignment: .leading)
                .foregroundStyle(AppColor.text.textSecondary)
        }
    }
}

#Preview {
    ContentPosterCard(posterWidth: 128, title: "Son Fener", year: "2025")
}
