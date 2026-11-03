//
//  FontsPreviewView.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

#if DEBUG
import SwiftUI
 
struct FontsPreviewView: View {
    struct Style: Identifiable {
        let name: String
        let size: CGFloat
        let lineHeight: CGFloat
        let font: Font
        var id: String { name }
    }
 
    static let styles: [Style] = [
        Style(name: "largeTitle", size: AppFont.largeTitle.size, lineHeight: AppFont.largeTitle.lineHeight, font: AppFont.largeTitle.font),
        Style(name: "title1", size: AppFont.title1.size, lineHeight: AppFont.title1.lineHeight, font: AppFont.title1.font),
        Style(name: "title2", size: AppFont.title2.size, lineHeight: AppFont.title2.lineHeight, font: AppFont.title2.font),
        Style(name: "title3", size: AppFont.title3.size, lineHeight: AppFont.title3.lineHeight, font: AppFont.title3.font),
        Style(name: "headline", size: AppFont.headline.size, lineHeight: AppFont.headline.lineHeight, font: AppFont.headline.font),
        Style(name: "body", size: AppFont.body.size, lineHeight: AppFont.body.lineHeight, font: AppFont.body.font),
        Style(name: "subheadline", size: AppFont.subheadline.size, lineHeight: AppFont.subheadline.lineHeight, font: AppFont.subheadline.font),
        Style(name: "footnote", size: AppFont.footnote.size, lineHeight: AppFont.footnote.lineHeight, font: AppFont.footnote.font)
    ]
 
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                ForEach(Self.styles) { style in
                    VStack(alignment: .leading, spacing: 4) {
                        Text("\(style.name) · \(Int(style.size)) / \(Int(style.lineHeight))")
                            .font(.caption.monospaced())
                            .foregroundStyle(AppColor.text.textSecondary)
                        Text("Kum Saati")
                            .font(style.font)
                            .foregroundStyle(AppColor.text.textPrimary)
                    }
                }
            }
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .background(AppColor.backgrounds.background)
    }
}
 
#Preview("Typography") {
    FontsPreviewView()
}
#endif
