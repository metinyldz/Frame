//
//  ExploreView.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import SwiftUI

struct ExploreView: View {
    private enum Layout {
        static let brandIconSize: CGFloat = 22
        static let brandIconCornerRadius: CGFloat = 5
        static let titleTopSpacing: CGFloat = 26
        static let seeAllSpacing: CGFloat = 2
        static let seeAllIconSize: CGFloat = 10
        static let posterWidth: CGFloat = 168
        static let posterHeight: CGFloat = posterWidth / Constants.Size.posterAspectRatio
    }

    var body: some View {
        ZStack {
            Color.white.ignoresSafeArea()
            
            VStack(spacing: .zero) {
                ScrollView(showsIndicators: false) {
                    infoHeader
                        .padding(.top, Constants.Spacing.md)
                        .padding(.horizontal, Constants.Spacing.screenHorizontal)
                    
                    trendingThisWeek
                        .padding(.top, Constants.Spacing.lg)
                    
                    Spacer()
                }
            }
        }
    }
    
    private var infoHeader: some View {
        VStack(spacing: .zero) {
            HStack(spacing: Constants.Spacing.xs) {
                AppIcon.appIcon
                    .resizable()
                    .scaledToFit()
                    .frame(width: Layout.brandIconSize, height: Layout.brandIconSize)
                    .clipShape(RoundedRectangle(cornerRadius: Layout.brandIconCornerRadius, style: .continuous))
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
                .padding(.top, Layout.titleTopSpacing)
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
                    HStack(spacing: Layout.seeAllSpacing) {
                        Text("explore.seeAll.title")
                            .font(AppFont.subheadline.font)
                            .foregroundStyle(AppColor.text.textSecondary)
                            .accessibilityHint("explore.trendingThisWeek.seeAll.accessibility.hint")
                        
                        Image(systemName: "chevron.right")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: Layout.seeAllIconSize, height: Layout.seeAllIconSize)
                            .foregroundStyle(AppColor.text.textSecondary)
                    }
                }
            }
            .padding(.horizontal, Constants.Spacing.screenHorizontal)
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: Constants.Spacing.sm) {
                    Spacer(minLength: Constants.Spacing.sm)
                    
                    ForEach(0..<3) { _ in
                        VStack(spacing: Constants.Spacing.xs) {
                            Rectangle() // TODO: Add image
                                .frame(width: Layout.posterWidth, height: Layout.posterHeight)
                                .roundedCorners(Constants.CornerRadius.poster)
                            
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
                    
                    Spacer(minLength: Constants.Spacing.sm)
                }
            }
            .padding(.top, Constants.Spacing.md)
        }
    }
}

#Preview {
    ExploreView()
}
