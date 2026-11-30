//
//  LoginView.swift
//  nutriAiFood
//
//  Created by Ulugbek Umarov on 16/09/25.
//
import SwiftUI

struct LoginView: View {
    @State private var email: String = ""
    @EnvironmentObject var languageManager: LanguageManager

    var body: some View {
        VStack(alignment: .leading) {
            Spacer()

            Text(Strings.welcomeBack)
                .font(.appSemiBold(size: 28))
                .foregroundColor(AppColors.textWhite)

            Spacer().frame(height: 4)

            Text(Strings.welcomeBack)
                .font(.appRegular(size: 17))
                .foregroundColor(AppColors.textWhite)

            Spacer().frame(height: 48)

            CustomTextField(
                title: Strings.email,
                label: Strings.enterEmail,
                text: $email,
                errorText: nil
            )

            Spacer().frame(height: 20)

            CustomTextField(
                title: Strings.password,
                label: Strings.enterPassword,
                text: $email,
                errorText: nil
            )

            Spacer().frame(height: 12)

            HStack {
                Spacer()

                Button(action: {
                    print("Text clicked")
                }) {
                    Text(Strings.forgotPassword)
                        .foregroundColor(AppColors.textWhite)
                }
            }

            HStack(alignment: .center) {
                VStack {
                    Divider().background(.thunder)
                }

                Text(Strings.orText)
                    .font(.appRegular(size: 13))
                    .foregroundColor(AppColors.textWhite)
                    .padding(.horizontal)

                VStack {
                    Divider().background(.thunder)
                }
            }.padding(.vertical, 32)

            CustomButton.elevated(
                title: Strings.continueWithGoogle,
                icon: Image(Assets.google),
                backgroundColor: .thunder,
                titleColor: .white,
                action: {
                    languageManager.switchLanguage(to: AppLang.en.name)
                }
            )

            Spacer().frame(height: 20)

            CustomButton.elevated(
                title: Strings.continueWithApple,
                icon: Image(Assets.google),
                backgroundColor: .thunder,
                titleColor: AppColors.textWhite,
                action: {
                    languageManager.switchLanguage(to: AppLang.ru.name)
                }
            )

            Spacer()

            CustomButton.elevated(
                title: Strings.login,
                backgroundColor: AppColors.primary,
                titleColor: AppColors.textWhite,
                action: {}
            )

            Spacer().frame(height: 24)

            HStack {
                Text(Strings.dontHaveAccount)
                    .foregroundColor(AppColors.textWhite)

                Button(action: {
                    print("Text clicked")
                }) {
                    Text(Strings.signup)
                        .foregroundColor(AppColors.primary)
                }
            }.frame(maxWidth: .infinity, alignment: .center)
        }
        .padding()
    }
}
