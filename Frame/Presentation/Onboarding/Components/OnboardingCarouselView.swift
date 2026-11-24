//
//  OnboardingCarouselView.swift
//  Frame
//
//  Created by Metin Yıldız on 19.11.2026.
//

import SwiftUI

struct OnboardingCarouselView: View {
    let size: CGSize
    let pages: [OnboardingPageItem]
    @Binding var currentPage: Int?

    @State private var scrollContentHeight: CGFloat = .zero

    var body: some View {
        ScrollView(.horizontal) {
            HStack(alignment: .top, spacing: .zero) {
                ForEach(pages) { page in
                    OnboardingPageView(
                        page: page,
                        screenHeight: size.height,
                        pageCount: pages.count,
                        currentPage: currentPage
                    )
                    .frame(width: size.width)
                    .id(page.id)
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
        pages: OnboardingPageItem.defaultPages,
        currentPage: .constant(0)
    )
    .background(AppColor.backgrounds.background)
}
