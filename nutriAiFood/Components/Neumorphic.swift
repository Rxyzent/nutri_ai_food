//
//  Neumorphic.swift
//  nutriAiFood
//
//  Created by Ulugbek Umarov on 19/09/25.
//

import SwiftUI

enum NeumorphicStyle {
    case convex // выпуклый
    case concave // вдавленный
    case emboss // смешанный
}

struct NeumorphicCircle: View {
    let size: CGFloat
    let style: NeumorphicStyle
    let color: Color

    var body: some View {
        Circle()
            .fill(color)
            .frame(width: size, height: size)
            .shadow(color: topShadow, radius: 6, x: -6, y: -6)
            .shadow(color: bottomShadow, radius: 6, x: 6, y: 6)
    }

    private var topShadow: Color {
        switch style {
        case .convex: return Color.white.opacity(0.7)
        case .concave: return Color.red
        case .emboss: return Color.yellow
        }
    }

    private var bottomShadow: Color {
        switch style {
        case .convex: return Color.black.opacity(0.2)
        case .concave: return Color.white.opacity(0.7)
        case .emboss: return Color.black.opacity(0.1)
        }
    }
}

struct PreviewNeumorphicCircle: PreviewProvider {
    static var previews: some View {
        HStack {
            NeumorphicCircle(size: 60, style: .convex, color: Color(.silverSand))
        }
        .padding()
        .previewLayout(.sizeThatFits)
    }
}
