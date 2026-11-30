//
//  CircleAvatar.swift
//  nutriAiFood
//
//  Created by Ulugbek Umarov on 26/09/25.
//

import SwiftUI

struct CircleAvatar: View {
    private let size: CGFloat
    private let image: Image?
    private let imageURL: URL?
    private let onPress: () -> Void
    private let placeholderText: String?

    init(size: CGFloat,
         image: Image,
         placeholderText: String? = nil,
         onPress: @escaping () -> Void) {
        self.size = size
        self.image = image
        self.imageURL = nil
        self.onPress = onPress
        self.placeholderText = placeholderText
    }

    init(size: CGFloat,
         imageURL: URL,
         placeholderText: String? = nil,
         onPress: @escaping () -> Void) {
        self.size = size
        self.image = nil
        self.imageURL = imageURL
        self.onPress = onPress
        self.placeholderText = placeholderText
    }

    var body: some View {
        Button(action: onPress) {
            Group {
                if let image = image {
                    image
                        .resizable()
                        .scaledToFill()
                } else if let url = imageURL {
                    if #available(iOS 15.0, *) {
                        AsyncImage(url: url) { phase in
                            switch phase {
                            case .empty:
                                placeholderView
                            case .success(let loaded):
                                loaded
                                    .resizable()
                                    .scaledToFill()
                            case .failure:
                                placeholderView
                            @unknown default:
                                placeholderView
                            }
                        }
                    } else {
                        placeholderView
                    }
                } else {
                    placeholderView
                }
            }
            .frame(width: size, height: size)
            .clipShape(Circle())
            .shadow(radius: max(2, size * 0.06))
            .contentShape(Circle()) // расширяет область нажатия ровно по кругу
        }
        .buttonStyle(PlainButtonStyle()) // убирает системную стилизацию кнопки
        .accessibilityLabel(Text("Profile avatar"))
    }

    private var placeholderView: some View {
        ZStack {
            Color.gray.opacity(0.3)
            if let text = placeholderText, !text.isEmpty {
                Text(String(text.prefix(1)).uppercased())
                    .font(.system(size: size * 0.42, weight: .semibold))
                    .foregroundColor(.white)
            } else {
                Image(systemName: "person.fill")
                    .font(.system(size: size * 0.42))
                    .foregroundColor(.white)
            }
        }
    }
}

