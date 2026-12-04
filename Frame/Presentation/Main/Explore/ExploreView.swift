//
//  ExploreView.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import SwiftUI

struct ExploreView: View {
    
    var body: some View {
        VStack(spacing: .zero) {
            infoHeader
                .padding(.top, 16)
                .padding(.horizontal, 16)
            
            trendingThisWeek
                .padding(.top, 24)
            
            Spacer()
        }
    }
    
    private var infoHeader: some View {
        VStack(spacing: .zero) {
            HStack(spacing: .zero) {
                Rectangle() // TODO: Add app icon
                    .frame(width: 22, height: 22)
                    .accessibilityHidden(true)
                
                Text(verbatim: "FRAME")
                    .font(AppFont.wordmark.font)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .foregroundStyle(AppColor.text.textPrimary)
            }
            
            Text("explore.title")
                .font(AppFont.largeTitle.font)
                .frame(maxWidth: .infinity, alignment: .leading)
                .foregroundStyle(AppColor.text.textPrimary)
                .accessibilityAddTraits(.isHeader)
                .padding(.top, 26)
        }
    }
    
    private var trendingThisWeek: some View {
        VStack(spacing: .zero) {
            HStack(spacing: .zero) {
                Text("explore.trendingThisWeek.title")
                    .font(AppFont.title2.font)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .foregroundStyle(AppColor.text.textPrimary)
                    .accessibilityAddTraits(.isHeader)
                
                Spacer()
                
                Button {
                    //TODO: Add to navigate sections
                } label: {
                    HStack(spacing: 2) {
                        Text("explore.seeAll.title")
                            .font(AppFont.subheadline.font)
                            .foregroundStyle(AppColor.text.textSecondary)
                            .accessibilityHint("explore.trendingThisWeek.seeAll.accessibility.hint")
                        
                        Image(systemName: "chevron.right")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 10, height: 10)
                            .foregroundStyle(AppColor.text.textSecondary)
                    }
                }
            }
            .padding(.horizontal, 16)
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    Spacer(minLength: 12)
                    
                    ForEach(0..<3) { _ in
                        VStack(spacing: 8) {
                            Rectangle() // TODO: Add image
                                .frame(width: 168, height: 252)
                                .roundedCorners(12.0)
                            
                            Text("Son Fener")
                                .font(AppFont.headline.font)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .foregroundStyle(AppColor.text.textPrimary)
                            
                            Text("2025")
                                .font(AppFont.footnote.font)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .foregroundStyle(AppColor.text.textSecondary)
                        }
                    }
                    
                    Spacer(minLength: 12)
                }
            }
            .padding(.top, 16)
        }
    }
}

#Preview {
    ExploreView()
}
