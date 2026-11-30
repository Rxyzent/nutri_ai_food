//
//  nutriAiFoodApp.swift
//  nutriAiFood
//
//  Created by Ulugbek Umarov on 16/09/25.
//

import SwiftUI

@main
struct nutriAiFoodApp: App {
    @StateObject private var languageManager = LanguageManager()

    var body: some Scene {
        WindowGroup {
            ZStack {
                AppColors.thunder.ignoresSafeArea()
                MainTabView()
            }
            .environmentObject(languageManager)
        }
    }
}
