//
//  CustomTextField.swift
//  nutriAiFood
//
//  Created by Ulugbek Umarov on 16/09/25.
//

import SwiftUI

struct CustomTextField: View {
    let title: String
    let label: String
    @Binding var text: String

    var errorText: String? = nil
    var errorBorder: Color = .red
    var normalBorder: Color = .gray
    var borderRadius: CGFloat = 8
    var textColor: Color = AppColors.textWhite
    var backgroundColor: Color = .onyx

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.appRegular(size: 17))
                .foregroundColor(AppColors.textWhite)

            // Текстовое поле
            TextField("", text: $text)
                .placeholder(when: text.isEmpty) {
                    Text(label).foregroundColor(AppColors.silver)
                }
                .padding()
                .background(backgroundColor)
                .foregroundColor(textColor)
                .overlay(
                    RoundedRectangle(cornerRadius: borderRadius)
                        .stroke(errorText == nil ? normalBorder : errorBorder, lineWidth: 1.5)
                        .foregroundColor(AppColors.thunder)
                )
                .cornerRadius(borderRadius)

            // Ошибка
            if let errorText = errorText {
                Text(errorText)
                    .font(.appRegular(size: 15))
                    .foregroundColor(AppColors.reddish)
            }
        }
    }
}

#Preview {
    StatefulPreviewWrapper("") { binding in
        VStack(spacing: 20) {
            CustomTextField(
                title: "Username",
                label: "Enter username",
                text: binding,
                errorText: binding.wrappedValue.isEmpty ? "Field cannot be empty" : nil,
                borderRadius: 12,
                backgroundColor: Color(.systemGray6)
            )
            .padding()
        }
    }
}
