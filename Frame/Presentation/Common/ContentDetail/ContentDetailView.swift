//
//  ContentDetailView.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import SwiftUI

struct ContentDetailView: View {
    var body: some View {
        ScrollView(showsIndicators: false) {
            ZStack(alignment: .top) {
                // TODO: Add Poster Image
                AppIcon.common.posterPlaceholderFilmCard
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(maxWidth: .infinity)
                    .frame(height: 330)
                    .clipped()
                    .overlay {
                        LinearGradient(
                            stops: [
                                .init(color: AppColor.backgrounds.background.opacity(0), location: 0.45),
                                .init(color: AppColor.backgrounds.background.opacity(0.85), location: 0.86),
                                .init(color: AppColor.backgrounds.background, location: 1)
                            ],
                            startPoint: .top, endPoint: .bottom
                        )
                    }
                
                VStack(spacing: .zero) {
                    header
                        .padding(.top, 240)
                        .padding(.horizontal, 16)
                    
                    genreList
                        .padding(.top, 16)
                    
                    favoriteButton
                        .padding(.top, 24)
                        .padding(.horizontal, 16)
                    
                    overview
                        .padding(.top, 24)
                        .padding(.horizontal, 16)
                    
                    castList
                        .padding(.top, 24)
                    
                    relatedContents
                        .padding(.top, 40)
                }
            }
        }
        .ignoresSafeArea(edges: .top)
        .background(AppColor.backgrounds.background)
    }
    
    private var backdropImage: some View {
        EmptyView()
    }
    
    private var header: some View {
        HStack(spacing: 16) {
            AppIcon.common.posterPlaceholderFilmCard
                .resizable()
                .frame(width: 120, height: 180)
                .roundedCorners(12)
                .clipped()
          
            VStack(spacing: 6) {
                Text(verbatim: "Kum Saati")
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .font(AppFont.heading6Heavy.font)
                    .foregroundStyle(AppColor.text.textPrimary)
                
                Text(verbatim: "2026 · 2 sa 18 dk")
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .font(AppFont.link.font)
                    .foregroundStyle(AppColor.text.textSecondary)
                
                HStack(spacing: .zero) {
                    AppIcon.icons.starFill
                        .renderingMode(.template)
                        .foregroundStyle(AppColor.accent.accent)
                    
                    Text(verbatim: "8,4/ 10 · TMDB")
                        .font(AppFont.linkBold.font)
                        .foregroundStyle(AppColor.text.textSecondary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
    }
    
    private var genreList: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                Spacer(minLength: 16)
                
                ForEach(0..<5, id: \.self) { _ in
                    Text("Bilim Kurgu")
                        .lineLimit(1)
                        .padding(8)
                        .background(AppColor.backgrounds.surface, in: Capsule())
                        .overlay(Capsule().strokeBorder(AppColor.lines.separator, lineWidth: 1))
                }
                
                Spacer(minLength: 16)
            }
        }
    }
    
    private var favoriteButton: some View {
        Button {
            print("Favoriye eklendi")
        } label: {
            HStack(spacing: 8) {
                AppIcon.icons.heart
                    .resizable()
                    .renderingMode(.template)
                    .frame(width: 20, height: 20)
                    .foregroundStyle(AppColor.accent.accent)
                
                Text("Favorilere Ekle")
                    .foregroundStyle(AppColor.text.textPrimary)
                    .font(AppFont.heading12Semibold.font)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 14)
        }
        .background(AppColor.backgrounds.surface, in: RoundedRectangle(cornerRadius: 14))
        .overlay(RoundedRectangle(cornerRadius: 14).strokeBorder(AppColor.lines.separator, lineWidth: 1))

    }
    
    private var overview: some View {
        VStack(spacing: 8) {
            Text("Konu")
                .frame(maxWidth: .infinity, alignment: .leading)
                .lineLimit(1)
                .font(AppFont.heading10.font)
                .foregroundStyle(AppColor.text.textPrimary)
            
            Text(verbatim: "Çölün ortasında zamanı durduran bir kum saati bulan genç haritacı Mira, kaybolan kervanların izini sürerken bin yıllık bir sırrın parçası olduğunu fark eder. Zaman daraldıkça geçmişi değiştirmenin bedelini de öğrenecektir.")
                .lineLimit(nil)
                .font(AppFont.heading12Long.font)
                .foregroundStyle(AppColor.text.textPrimary)
            HStack(spacing: .zero) {
                Button {
                    // TODO: Toggle the text between to show more or less
                } label: {
                    Text("Devamını Oku")
                        .font(AppFont.linkSemibold.font)
                        .foregroundStyle(AppColor.accent.accent)
                }
                .frame(height: 44)
                
                Spacer()
            }
        }
    }
    
    private var castList: some View {
        VStack(spacing: .zero) {
            Text("Oyuncular")
                .frame(maxWidth: .infinity, alignment: .leading)
                .font(AppFont.heading9.font)
                .foregroundStyle(AppColor.text.textPrimary)
                .padding(.horizontal, 16)
                .padding(.bottom, 16)
            
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    Spacer(minLength: 16)
                    
                    ForEach(0..<5, id: \.self) { _ in
                        VStack(spacing: .zero) {
                            AppIcon.common.personPlaceholder
                                .resizable()
                                .frame(width: 80, height: 80)
                                .aspectRatio(contentMode: .fit)
                                .padding(.bottom, 8)
                            
                            Text(verbatim: "Deniz Arslan")
                                .frame(maxWidth: .infinity, alignment: .center)
                                .font(AppFont.captionSemibold.font)
                                .foregroundStyle(AppColor.text.textPrimary)
                                .lineLimit(2)
                            
                            Text(verbatim: "Mira")
                                .frame(maxWidth: .infinity, alignment: .center)
                                .font(AppFont.heading13.font)
                                .foregroundStyle(AppColor.text.textSecondary)
                                .lineLimit(2)
                        }
                        .frame(width: 80)
                    }
                    
                    Spacer(minLength: 16)
                }
            }
        }
    }
    
    private var relatedContents: some View {
        VStack(spacing: .zero) {
            Text("Benzer Yapımlar")
                .frame(maxWidth: .infinity, alignment: .leading)
                .font(AppFont.heading9.font)
                .foregroundStyle(AppColor.text.textPrimary)
                .padding(.horizontal, 16)
                .padding(.bottom, 16)
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    Spacer(minLength: 16)
                    
                    ForEach(0..<5, id: \.self) { _ in
                        VStack(spacing: .zero) {
                            AppIcon.common.posterPlaceholderFilmCard
                                .resizable()
                                .frame(width: 128, height: 192)
                                .roundedCorners(12)
                                .clipped()
                                .overlay(alignment: .topLeading) {
                                    HStack(spacing: 3) {
                                        AppIcon.icons.starFill
                                            .resizable()
                                            .renderingMode(.template)
                                            .frame(width: 13, height: 13)
                                            .foregroundStyle(AppColor.accent.accent)
                                            .aspectRatio(contentMode: .fit)
                                            .padding(.leading, 8)
                                        
                                        Text(verbatim: "8,0")
                                            .font(AppFont.heading13Bold.font)
                                            .foregroundStyle(AppColor.text.textPrimary)
                                            .lineLimit(1)
                                            .padding(.trailing, 8)
                                            .padding(.vertical, 4)
                                        
                                    }
                                    .background(AppColor.backgrounds.surface, in: Capsule())
                                    .padding(.top, 8)
                                    .padding(.leading, 8)
                                }
                                .padding(.bottom, 8)
                            
                            Text(verbatim: "Yörünge")
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .font(AppFont.linkSemibold.font)
                                .foregroundStyle(AppColor.text.textPrimary)
                                .lineLimit(2)
                            
                            Text(verbatim: "2026")
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .font(AppFont.caption.font)
                                .foregroundStyle(AppColor.text.textSecondary)
                                .lineLimit(2)
                        }
                        .frame(width: 128)
                    }
                    
                    Spacer(minLength: 16)
                }
            }
        }
    }
}

#Preview {
    ContentDetailView()
}
