//
//  PersonCard.swift
//  Frame
//
//  Created by Metin Yıldız on 4.12.2026.
//

import SwiftUI

struct PersonCard: View {
    var cardSize: CGSize
    var imageUrl: URL? = nil
    var title: String
    var description: String

    var body: some View {
        VStack(spacing: .zero) {
            profileImage

            Text(title)
                .font(AppFont.captionEyebrow.font)
                .frame(maxWidth: .infinity, alignment: .leading)
                .foregroundStyle(AppColor.text.textPrimary)
                .lineLimit(2)

            Text(description)
                .font(AppFont.heading13.font)
                .frame(maxWidth: .infinity, alignment: .leading)
                .foregroundStyle(AppColor.text.textSecondary)
                .lineLimit(2)
            
            Spacer()
        }
        .frame(width: cardSize.width)
    }

    @ViewBuilder
    private var profileImage: some View {
        if let imageUrl {
            AsyncImage(url: imageUrl) { phase in
                switch phase {
                case .success(let image):
                    image
                        .resizable()
                        .scaledToFill()
                        .frame(width: cardSize.width, height: cardSize.height)
                        .clipShape(Circle())
                case .empty, .failure:
                    placeholderImage
                @unknown default:
                    placeholderImage
                }
            }
        } else {
            placeholderImage
        }
    }

    private var placeholderImage: some View {
        AppIcon.mainTab.explore.personPlaceholder
            .resizable()
            .scaledToFit()
            .frame(width: cardSize.width, height: cardSize.height)
    }
}

#Preview {
    PersonCard(
        cardSize: CGSize(width: 80, height: 80),
        title: "Deniz Arslan",
        description: "Kum Saati, Derin Mavi"
    )
}
