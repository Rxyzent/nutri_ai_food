//
//  BundleExtension.swift
//  nutriAiFood
//
//  Created by Ulugbek Umarov on 18/09/25.
//

import Foundation

extension Bundle {
    private static var customLanguageBundle: Bundle?

    static func setLanguage(_ language: String) {
        guard let path = Bundle.main.path(forResource: language, ofType: "lproj"),
              let bundle = Bundle(path: path)
        else {
            customLanguageBundle = nil
            return
        }
        customLanguageBundle = bundle
    }

    static func localizedString(forKey key: String) -> String {
        customLanguageBundle?.localizedString(forKey: key, value: nil, table: nil)
            ?? NSLocalizedString(key, comment: "")
    }
}
