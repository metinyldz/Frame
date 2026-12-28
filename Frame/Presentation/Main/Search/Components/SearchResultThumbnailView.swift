//
//  SearchResultThumbnailView.swift
//  Frame
//
//  Created by Metin Yıldız on 28.12.2026.
//

import SwiftUI

struct SearchResultThumbnailView: View {
    let type: SearchResultType

    var body: some View {
        switch type {
        case .movie, .tv:
            AppIcon.common.posterPlaceholderFilmCard
                .resizable()
                .scaledToFill()
                .frame(
                    width: Constants.Size.thumbnailWidth,
                    height: Constants.Size.thumbnailHeight
                )
                .background(AppColor.backgrounds.fill)
                .roundedCorners(Constants.CornerRadius.poster)
                .accessibilityHidden(true)
        case .person:
            AppIcon.common.personPlaceholder
                .resizable()
                .scaledToFill()
                .frame(
                    width: Constants.Size.thumbnailWidth,
                    height: Constants.Size.thumbnailWidth
                )
                .clipShape(Circle())
                .accessibilityHidden(true)
        }
    }
}

#Preview {
    HStack(spacing: Constants.Spacing.md) {
        SearchResultThumbnailView(type: .movie)
        SearchResultThumbnailView(type: .person)
    }
    .padding()
    .background(AppColor.backgrounds.surface)
}
