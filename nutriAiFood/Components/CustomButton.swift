//
//  CustomButton.swift
//  nutriAiFood
//
//  Created by Ulugbek Umarov on 16/09/25.
//

import SwiftUI

struct CustomButton: View {
    let title: String
    let icon: Image?
    let backgroundColor: Color
    let titleColor: Color
    let borderColor: Color?
    let action: () -> Void

    private init(
        title: String,
        icon: Image? = nil,
        backgroundColor: Color,
        titleColor: Color,
        borderColor: Color? = nil,
        action: @escaping () -> Void
    ) {
        self.title = title
        self.icon = icon
        self.backgroundColor = backgroundColor
        self.titleColor = titleColor
        self.borderColor = borderColor
        self.action = action
    }

    static func elevated(
        title: String,
        icon: Image? = nil,
        backgroundColor: Color,
        titleColor: Color,
        action: @escaping () -> Void
    ) -> CustomButton {
        return CustomButton(
            title: title,
            icon: icon,
            backgroundColor: backgroundColor,
            titleColor: titleColor,
            borderColor: nil,
            action: action
        )
    }

    static func outlined(
        title: String,
        icon: Image? = nil,
        borderColor: Color,
        titleColor: Color,
        action: @escaping () -> Void
    ) -> CustomButton {
        return CustomButton(
            title: title,
            icon: icon,
            backgroundColor: .clear,
            titleColor: titleColor,
            borderColor: borderColor,
            action: action
        )
    }

    var body: some View {
        Button(action: action) {
            HStack(spacing: 12) {
                if let icon = icon {
                    icon
                        .resizable()
                        .frame(width: 24, height: 24)
                        .foregroundColor(titleColor)
                }

                Text(title)
                    .foregroundColor(titleColor)
                    .font(.system(size: 18, weight: .semibold))
            }
            .padding()
            .frame(maxWidth: .infinity)
            .background(backgroundColor)
            .cornerRadius(12)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(borderColor ?? .clear, lineWidth: 2)
            )
        }
    }
}

#Preview {
    CustomButton.elevated(
        title: "Primary Button",
        icon: Image("apple_logo"),
        backgroundColor: .blue,
        titleColor: .white,
        action: {}
    ).padding()
}
