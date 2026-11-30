//
//  MainTabs.swift
//  nutriAiFood
//
//  Created by Ulugbek Umarov on 19/09/25.
//

import SwiftUI

enum MainTab: Hashable {
    case home, analysis, ai, diets, settings
}

struct MainTabView: View {
    @State private var selected: MainTab = .home

    var body: some View {
        ZStack {
            // Контент табов
            Group {
                switch selected {
                case .home: HomeView()
                case .analysis: AddView()
                case .ai: ProfileView()
                case .diets: HomeView()
                case .settings: HomeView()
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)

            // Кастомный bottom bar с floating center button
            VStack {
                Spacer()
                CustomBottomBar(selected: $selected)
            }
            .ignoresSafeArea(edges: .bottom) // чтобы контролировать padding самостоятельно
        }
    }
}

struct AddView: View { var body: some View {AppColors.darkMid.ignoresSafeArea(); Text("Add").font(.largeTitle) } }
struct ProfileView: View { var body: some View { AppColors.darkMid.ignoresSafeArea(); Text("Profile").font(.largeTitle) } }

struct CustomBottomBar: View {
    @Binding var selected: MainTab

    // Параметры оформления
    private let bottomPadding: CGFloat = 20
    private let barHeight: CGFloat = 66
    private let cornerRadius: CGFloat = 100

    var body: some View {
        HStack {
            HStack {
                Spacer().frame(width: 6)
                tabButton(tab: .home, enabledIcon: Assets.home, disabledIcon: Assets.homeFill)
                Spacer().frame(width: 16)
                tabButton(tab: .analysis, enabledIcon: Assets.analysis, disabledIcon: Assets.analysisFill)
                Spacer().frame(width: 16)
                tabButton(tab: .ai, enabledIcon: Assets.ai, disabledIcon: Assets.aiFill)
                Spacer().frame(width: 16)
                tabButton(tab: .diets, enabledIcon: Assets.diets, disabledIcon: Assets.dietsFill)
                Spacer().frame(width: 16)
                tabButton(tab: .settings, enabledIcon: Assets.settings, disabledIcon: Assets.settingsFill)
                Spacer().frame(width: 6)
            }
        }
//        .frame(height: barHeight)
//        .background(
//            RoundedRectangle(cornerRadius: cornerRadius)
//                .foregroundColor(AppColors.thunder)
//        )
        .padding(.bottom, bottomPadding)
    }

    // Кнопки табов
    @ViewBuilder
    private func tabButton(tab: MainTab,
                           enabledIcon: String,
                           disabledIcon: String) -> some View
    {
        Toggle(isOn: Binding(
            get: { selected == tab },
            set: { newValue in
                if newValue {
                    selected = tab
                }
            }
        )) {
            Image(selected == tab ? enabledIcon : disabledIcon)
                .resizable()
                .scaledToFit()
                .frame(width: 16, height: 16)
                .foregroundColor(.white)
        }
        .toggleStyle(NeumorphicToogleStyle())
    }
}

struct MainTabView_Previews: PreviewProvider {
    static var previews: some View {
        MainTabView()
    }
}

#Preview {
    MainTabView()
}
