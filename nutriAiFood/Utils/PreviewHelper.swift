//
//  PreviewHelper.swift
//  nutriAiFood
//
//  Created by Ulugbek Umarov on 16/09/25.
//

import SwiftUI

/// Вспомогательный wrapper для передачи @Binding в Preview
struct StatefulPreviewWrapper<Value, Content: View>: View {
    @State private var value: Value
    private let content: (Binding<Value>) -> Content

    init(_ value: Value, @ViewBuilder content: @escaping (Binding<Value>) -> Content) {
        _value = State(initialValue: value)
        self.content = content
    }

    var body: some View {
        content($value)
    }
}
