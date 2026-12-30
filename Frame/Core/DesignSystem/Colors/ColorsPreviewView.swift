//
//  ColorsPreviewView.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

#if DEBUG
import SwiftUI
 
struct ColorsPreviewView: View {
    struct Swatch: Sendable, Identifiable {
        let name: String
        let resource: ColorResource
        var id: String { name }
    }
 
    struct Group: Sendable, Identifiable {
        let name: String
        let swatches: [Swatch]
        var id: String { name }
    }
 
    static let groups: [Group] = [
        Group(name: "Backgrounds", swatches: [
            Swatch(name: "background", resource: .frameBackground),
            Swatch(name: "surface", resource: .frameSurface),
            Swatch(name: "fill", resource: .frameFill)
        ]),
        Group(name: "Text", swatches: [
            Swatch(name: "textPrimary", resource: .framePrimaryText),
            Swatch(name: "textSecondary", resource: .frameSecondaryText)
        ]),
        Group(name: "Accent", swatches: [
            Swatch(name: "accent", resource: .frameAccent),
            Swatch(name: "accentInk", resource: .frameAccentInk),
            Swatch(name: "onAccent", resource: .frameOnAccent)
        ]),
        Group(name: "Lines", swatches: [
            Swatch(name: "separator", resource: .frameSeparator)
        ]),
        Group(name: "Shadow", swatches: [
            Swatch(name: "shadow", resource: .frameShadow)
        ])
    ]
 
    var groups: [Group] = ColorsPreviewView.groups
 
    private let columns = [GridItem(.adaptive(minimum: 280), spacing: 16, alignment: .top)]
 
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                ForEach(groups) { group in
                    VStack(alignment: .leading, spacing: 12) {
                        Text(group.name)
                            .font(AppFont.heading10.font)
                            .foregroundStyle(Color(.framePrimaryText))
                        LazyVGrid(columns: columns, alignment: .leading, spacing: 12) {
                            ForEach(group.swatches) { swatch in
                                SwatchRow(swatch: swatch)
                            }
                        }
                    }
                }
            }
            .padding()
        }
        .scrollIfNeeded()
        .background(Color(.frameBackground))
    }
}
 
private struct SwatchRow: View {
    let swatch: ColorsPreviewView.Swatch
 
    var body: some View {
        HStack(spacing: 12) {
            ZStack {
                HStack(spacing: 0) {
                    Color.gray.opacity(0.35)
                    Color.gray.opacity(0.75)
                }
                Color(swatch.resource)
            }
            .frame(width: 56, height: 56)
            .clipShape(RoundedRectangle(cornerRadius: 10))
            .overlay(RoundedRectangle(cornerRadius: 10).strokeBorder(Color(.frameSeparator)))
 
            VStack(alignment: .leading, spacing: 2) {
                Text(swatch.name)
                    .font(AppFont.linkSemibold.font)
                    .foregroundStyle(Color(.framePrimaryText))
                Text("Dark \(Self.describe(swatch.resource, scheme: .dark))")
                Text("Light \(Self.describe(swatch.resource, scheme: .light))")
            }
            .font(AppFont.heading13.font.monospaced())
            .foregroundStyle(Color(.frameSecondaryText))
            Spacer(minLength: 0)
        }
    }
 
    private static func describe(_ resource: ColorResource, scheme: ColorScheme) -> String {
        var env = EnvironmentValues()
        env.colorScheme = scheme
        let resolved = Color(resource).resolve(in: env)
        guard let space = CGColorSpace(name: CGColorSpace.sRGB),
              let cg = resolved.cgColor.converted(to: space, intent: .defaultIntent, options: nil),
              let c = cg.components, c.count >= 3
        else { return "n/a" }
        let hex = c.prefix(3).map { String(format: "%02X", Int(($0 * 255).rounded())) }.joined()
        return "#\(hex) @\(Int((cg.alpha * 100).rounded()))%"
    }
}
 
#Preview {
    ColorsPreviewView()
}
#endif
