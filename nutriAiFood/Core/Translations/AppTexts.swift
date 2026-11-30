//
//  AppTexts.swift
//  nutriAiFood
//
//  Created by Ulugbek Umarov on 18/09/25.
//

import Foundation

enum Strings {
    static var welcomeBack: String { Bundle.localizedString(forKey: "welcome_back") }
    static var email: String { Bundle.localizedString(forKey: "email") }
    static var enterEmail: String { Bundle.localizedString(forKey: "enter_email") }
    static var password: String { Bundle.localizedString(forKey: "password") }
    static var enterPassword: String { Bundle.localizedString(forKey: "enter_password") }
    static var forgotPassword: String { Bundle.localizedString(forKey: "forgot_password") }
    static var orText: String { Bundle.localizedString(forKey: "or_text") }
    static var continueWithGoogle: String { Bundle.localizedString(forKey: "continue_with_google") }
    static var continueWithApple: String { Bundle.localizedString(forKey: "continue_with_apple") }
    static var login: String { Bundle.localizedString(forKey: "log_in") }
    static var dontHaveAccount: String { Bundle.localizedString(forKey: "dont_have_account") }
    static var signup: String { Bundle.localizedString(forKey: "sign_up") }
    static var goodMorning: String { Bundle.localizedString(forKey: "good_morning") }
}
