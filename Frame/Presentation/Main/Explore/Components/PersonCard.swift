//
//  PersonCard.swift
//  Frame
//
//  Created by Metin Yıldız on 4.12.2026.
//

import SwiftUI

struct PersonCard: View {
    var cardSize: CGSize
    var title: String
    var description: String
    
    var body: some View {
        VStack(spacing: .zero) {
            AppIcon.mainTab.explore.personPlaceholder // TODO: Add real Image
                .resizable()
                .frame(width: cardSize.width, height: cardSize.height)
                .aspectRatio(contentMode: .fit)
            
            Text(title)
                .font(AppFont.captionEyebrow.font)
                .frame(maxWidth: .infinity, alignment: .leading)
                .foregroundStyle(AppColor.text.textPrimary)
                .lineLimit(2)
            
            Text(description)
                .font(AppFont.heading13.font)
                .frame(maxWidth: .infinity, alignment: .leading)
                .foregroundStyle(AppColor.text.textSecondary)
                .lineLimit(1)
        }
        .frame(width: cardSize.width)
    }
}

#Preview {
    PersonCard(
        cardSize: CGSize(width: 80, height: 80),
        title: "Deniz Arslan",
        description: "Kum Saati, Derin Mavi"
    )
}
