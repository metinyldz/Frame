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
        Style(name: "footnote", size: AppFont.footnote.size, lineHeight: AppFont.footnote.lineHeight, font: AppFont.footnote.font),
        Style(name: "caption", size: AppFont.caption.size, lineHeight: AppFont.caption.lineHeight, font: AppFont.caption.font)
    ]
 
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                ForEach(Self.styles) { style in
                    VStack(alignment: .leading, spacing: 4) {
                        Text("\(style.name) · \(Int(style.size)) / \(Int(style.lineHeight))")
                            .font(AppFont.caption.font.monospaced())
                            .foregroundStyle(AppColor.text.textSecondary)
                        Text("Kum Saati")
                            .font(style.font)
                            .foregroundStyle(AppColor.text.textPrimary)
                    }
                }

                Divider()

                VStack(alignment: .leading, spacing: 12) {
                    Text("Weights")
                        .font(AppFont.title3.font(.bold))
                        .foregroundStyle(AppColor.text.textPrimary)

                    ForEach(AppFont.Weight.allCases, id: \.rawValue) { weight in
                        VStack(alignment: .leading, spacing: 2) {
                            Text("\(weight.rawValue) · \(weight.displayName)")
                                .font(AppFont.caption.font.monospaced())
                                .foregroundStyle(AppColor.text.textSecondary)
                            Text("FRAME · Kum Saati")
                                .font(AppFont.body.font(weight))
                                .foregroundStyle(AppColor.text.textPrimary)
                        }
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
