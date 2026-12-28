//
//  SuggestionView.swift
//  Frame
//
//  Created by Metin Yıldız on 28.12.2026.
//

import SwiftUI

struct SuggestionView: View {
    var year: String = "2025"
    var genres: String = "Gizem, Gerilim"
    
    var body: some View {
        VStack(spacing: .zero) {
            header
            
            posterInfo
            
            Spacer()
            
            HStack(spacing: Constants.Spacing.sm) {
                PrimaryActionButton(
                    title: "Başka Öner",
                    icon: AppIcon.icons.shuffle,
                    style: .secondary
                ) {
                    // TODO: Add suggest another action
                }

                PrimaryActionButton(
                    title: "Detayları Gör"
                ) {
                    // TODO: Add view details action
                }
            }
            .padding(.horizontal, Constants.Spacing.screenHorizontal)
            .padding(.bottom, Constants.Spacing.md)
        }
    }
    
    private var header: some View {
        HStack(spacing: Constants.Spacing.xs) {
            genreList
            
            genreList
            
            Spacer()
            
            Button("Seçimi Değiştir") {
                // TODO: Add action
            }
            .font(AppFont.link.font)
            .foregroundStyle(AppColor.accent.accent)
            .lineLimit(1)
        }
        .padding(.top, Constants.Spacing.lg)
        .padding(.horizontal, Constants.Spacing.md)
    }
    
    private var genreList: some View {
        HStack(spacing: Constants.Spacing.xs) {
            AppIcon.icons.film
                .resizable()
                .frame(
                    width: Constants.Size.smallIconWidth,
                    height: Constants.Size.smallIconHeight
                )
                .aspectRatio(contentMode: .fit)
            
            Text(verbatim: "Film")
                .foregroundStyle(AppColor.text.textPrimary)
                .font(AppFont.captionSemibold.font)
                .lineLimit(1)
        }
        .background(AppColor.backgrounds.surface, in: Capsule())
        .padding(Constants.Spacing.sm)
        .overlay(Capsule().strokeBorder(AppColor.lines.separator, lineWidth: 1))
    }
    
    private var posterInfo: some View {
        VStack(spacing: .zero) {
            AppIcon.common.posterPlaceholderFilmCard
                .resizable()
                .frame(width: 224, height: 336)
                .clipShape(RoundedRectangle(cornerRadius: Constants.CornerRadius.card))
                .clipped()
                .padding(.top, Constants.Spacing.md)
            
            Text(verbatim: "Son Fener")
                .font(AppFont.heading6.font)
                .foregroundStyle(AppColor.text.textPrimary)
                .padding(.top, Constants.Spacing.md)
            
            HStack(spacing: Constants.Spacing.xxs) {
                AppIcon.icons.starFill
                    .resizable()
                    .renderingMode(.template)
                    .frame(
                        width: Constants.Size.smallIconWidth,
                        height: Constants.Size.smallIconWidth
                    )
                    .foregroundStyle(AppColor.accent.accent)
                
                Text("7,9")
                    .font(AppFont.linkBold.font)
                    .foregroundStyle(AppColor.text.textPrimary)
                
                Text("\(year) · \(genres)")
                    .font(AppFont.link.font)
                    .foregroundStyle(AppColor.text.textSecondary)
                    .padding(.leading, Constants.Spacing.xxs)
            }
            .padding(.top, Constants.Spacing.xxs)
            
            Text("Issız bir adadaki son fener bekçisi, her gece aynı saatte kıyıya vuran işaretlerin peşine düşer. Fırtına yaklaşırken ışığın kime yol gösterdiği belirsizleşir.")
                .font(AppFont.link.font)
                .foregroundStyle(AppColor.text.textSecondary)
                .padding(.top, Constants.Spacing.sm)
                .padding(.horizontal, Constants.Spacing.md)
        }
    }
    
}

#Preview {
    NavigationStack {
        SuggestionView()
    }
}
