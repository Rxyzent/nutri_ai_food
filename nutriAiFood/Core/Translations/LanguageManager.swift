//
//  LanguageManager.swift
//  nutriAiFood
//
//  Created by Ulugbek Umarov on 18/09/25.
//

import SwiftUI

enum AppLang {
    case en
    case ru

    var name: String {
        switch self {
        case .en: return "en"
        case .ru: return "ru"
        }
    }
}

class LanguageManager: ObservableObject {
    @Published var currentLanguage: String {
        didSet {
            Bundle.setLanguage(currentLanguage)
            UserDefaults.standard.set(currentLanguage, forKey: "selectedLanguage")
        }
    }

    init() {
        currentLanguage = UserDefaults.standard.string(forKey: "selectedLanguage") ?? AppLang.en.name
        Bundle.setLanguage(currentLanguage)
    }

    func switchLanguage(to language: String) {
        currentLanguage = language
    }
}
