//
//  OnboardingCarouselView.swift
//  Frame
//
//  Created by Metin Yıldız on 19.11.2026.
//

import SwiftUI

struct OnboardingCarouselView: View {
    let size: CGSize
    let pageCount: Int
    @Binding var currentPage: Int?

    @State private var scrollContentHeight: CGFloat = .zero

    var body: some View {
        ScrollView(.horizontal) {
            HStack(spacing: .zero) {
                ForEach(0..<pageCount, id: \.self) { index in
                    OnboardingPageView(
                        screenHeight: size.height,
                        pageCount: pageCount,
                        currentPage: currentPage
                    )
                    .frame(width: size.width)
                    .id(index)
                }
            }
            .scrollTargetLayout()
            .onGeometryChange(for: CGFloat.self) { proxy in
                proxy.size.height
            } action: { newHeight in
                guard newHeight > .zero, scrollContentHeight != newHeight else { return }
                scrollContentHeight = newHeight
            }
        }
        .scrollPosition(id: $currentPage)
        .scrollBounceBehavior(.basedOnSize, axes: .horizontal)
        .scrollIndicators(.hidden)
        .scrollTargetBehavior(.paging)
        .frame(maxHeight: scrollContentHeight > .zero ? scrollContentHeight : nil)
    }
}

#Preview {
    OnboardingCarouselView(
        size: CGSize(
            width: Constants.Size.screenWidth,
            height: Constants.Size.screenHeight
        ),
        pageCount: 2,
        currentPage: .constant(0)
    )
    .background(AppColor.backgrounds.background)
}
