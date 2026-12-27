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
        Style(name: "heading3", size: AppFont.heading3.size, lineHeight: AppFont.heading3.lineHeight, font: AppFont.heading3.font),
        Style(name: "heading4", size: AppFont.heading4.size, lineHeight: AppFont.heading4.lineHeight, font: AppFont.heading4.font),
        Style(name: "heading5", size: AppFont.heading5.size, lineHeight: AppFont.heading5.lineHeight, font: AppFont.heading5.font),
        Style(name: "heading5Heavy", size: AppFont.heading5Heavy.size, lineHeight: AppFont.heading5Heavy.lineHeight, font: AppFont.heading5Heavy.font),
        Style(name: "heading6", size: AppFont.heading6.size, lineHeight: AppFont.heading6.lineHeight, font: AppFont.heading6.font),
        Style(name: "heading6Heavy", size: AppFont.heading6Heavy.size, lineHeight: AppFont.heading6Heavy.lineHeight, font: AppFont.heading6Heavy.font),
        Style(name: "heading9", size: AppFont.heading9.size, lineHeight: AppFont.heading9.lineHeight, font: AppFont.heading9.font),
        Style(name: "heading10", size: AppFont.heading10.size, lineHeight: AppFont.heading10.lineHeight, font: AppFont.heading10.font),
        Style(name: "heading10Wordmark", size: AppFont.heading10Wordmark.size, lineHeight: AppFont.heading10Wordmark.lineHeight, font: AppFont.heading10Wordmark.font),
        Style(name: "heading12", size: AppFont.heading12.size, lineHeight: AppFont.heading12.lineHeight, font: AppFont.heading12.font),
        Style(name: "heading12Semibold", size: AppFont.heading12Semibold.size, lineHeight: AppFont.heading12Semibold.lineHeight, font: AppFont.heading12Semibold.font),
        Style(name: "heading12Long", size: AppFont.heading12Long.size, lineHeight: AppFont.heading12Long.lineHeight, font: AppFont.heading12Long.font),
        Style(name: "heading12Relaxed", size: AppFont.heading12Relaxed.size, lineHeight: AppFont.heading12Relaxed.lineHeight, font: AppFont.heading12Relaxed.font),
        Style(name: "link", size: AppFont.link.size, lineHeight: AppFont.link.lineHeight, font: AppFont.link.font),
        Style(name: "linkMedium", size: AppFont.linkMedium.size, lineHeight: AppFont.linkMedium.lineHeight, font: AppFont.linkMedium.font),
        Style(name: "linkSemibold", size: AppFont.linkSemibold.size, lineHeight: AppFont.linkSemibold.lineHeight, font: AppFont.linkSemibold.font),
        Style(name: "linkBold", size: AppFont.linkBold.size, lineHeight: AppFont.linkBold.lineHeight, font: AppFont.linkBold.font),
        Style(name: "linkRelaxed", size: AppFont.linkRelaxed.size, lineHeight: AppFont.linkRelaxed.lineHeight, font: AppFont.linkRelaxed.font),
        Style(name: "caption", size: AppFont.caption.size, lineHeight: AppFont.caption.lineHeight, font: AppFont.caption.font),
        Style(name: "captionMedium", size: AppFont.captionMedium.size, lineHeight: AppFont.captionMedium.lineHeight, font: AppFont.captionMedium.font),
        Style(name: "captionSemibold", size: AppFont.captionSemibold.size, lineHeight: AppFont.captionSemibold.lineHeight, font: AppFont.captionSemibold.font),
        Style(name: "captionCompact", size: AppFont.captionCompact.size, lineHeight: AppFont.captionCompact.lineHeight, font: AppFont.captionCompact.font),
        Style(name: "captionEyebrow", size: AppFont.captionEyebrow.size, lineHeight: AppFont.captionEyebrow.lineHeight, font: AppFont.captionEyebrow.font),
        Style(name: "captionWordmark", size: AppFont.captionWordmark.size, lineHeight: AppFont.captionWordmark.lineHeight, font: AppFont.captionWordmark.font),
        Style(name: "heading13", size: AppFont.heading13.size, lineHeight: AppFont.heading13.lineHeight, font: AppFont.heading13.font),
        Style(name: "heading13Medium", size: AppFont.heading13Medium.size, lineHeight: AppFont.heading13Medium.lineHeight, font: AppFont.heading13Medium.font),
        Style(name: "heading13Semibold", size: AppFont.heading13Semibold.size, lineHeight: AppFont.heading13Semibold.lineHeight, font: AppFont.heading13Semibold.font),
        Style(name: "heading13Bold", size: AppFont.heading13Bold.size, lineHeight: AppFont.heading13Bold.lineHeight, font: AppFont.heading13Bold.font),
        Style(name: "heading13Tall", size: AppFont.heading13Tall.size, lineHeight: AppFont.heading13Tall.lineHeight, font: AppFont.heading13Tall.font),
        Style(name: "system", size: AppFont.system.size, lineHeight: AppFont.system.lineHeight, font: AppFont.system.font)
    ]
 
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                ForEach(Self.styles) { style in
                    VStack(alignment: .leading, spacing: 4) {
                        Text("\(style.name) · \(Int(style.size)) / \(Int(style.lineHeight))")
                            .font(AppFont.heading13.font.monospaced())
                            .foregroundStyle(AppColor.text.textSecondary)
                        Text("Kum Saati")
                            .font(style.font)
                            .foregroundStyle(AppColor.text.textPrimary)
                    }
                }

                Divider()

                VStack(alignment: .leading, spacing: 12) {
                    Text("Weights")
                        .font(AppFont.heading10.font)
                        .foregroundStyle(AppColor.text.textPrimary)

                    ForEach(AppFont.Weight.allCases, id: \.rawValue) { weight in
                        VStack(alignment: .leading, spacing: 2) {
                            Text("\(weight.rawValue) · \(weight.displayName)")
                                .font(AppFont.heading13.font.monospaced())
                                .foregroundStyle(AppColor.text.textSecondary)
                            Text("FRAME · Kum Saati")
                                .font(AppFont.heading12.font(weight))
                                .foregroundStyle(AppColor.text.textPrimary)
                        }
                    }
                }
            }
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .scrollIfNeeded()
        .background(AppColor.backgrounds.background)
    }
}
 
#Preview("Typography") {
    FontsPreviewView()
}
#endif
