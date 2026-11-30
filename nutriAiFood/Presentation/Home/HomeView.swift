//
//  HomeView.swift
//  nutriAiFood
//
//  Created by Ulugbek Umarov on 19/09/25.
//
import Foundation
import SwiftUI

struct HomeView: View {
    @State private var isToggled = false
    var body: some View {
        VStack {
            HStack {
                CircleAvatar(size: 40, imageURL: URL(string: "https://static.wikia.nocookie.net/league-of-legends-wild-rift-updates/images/8/89/Kai%27sa_Circle.png/revision/latest?cb=20210512031824")!) {
                               print("Tapped remote avatar")
                           }
                Text(Strings.goodMorning)
                    .font(.appMedium(size: 15))
                    .foregroundColor(AppColors.textWhite)
                Spacer()
                Button(action:{}){
                    Image(Assets.settings)
                        .foregroundColor(.white)
                }.buttonStyle(NeumorfismCircleStyle())
            }.padding()
            Spacer().frame(height:24)
            Button(action:{}) {
                Image(systemName: "heart.fill")
                    .foregroundStyle(AppColors.silver)
            }
            .buttonStyle(NeumorfismCircleStyle())
            
            Toggle(isOn:$isToggled){
                Image(systemName: "heart.fill")
                    .foregroundColor(.white)
            }
            .toggleStyle(NeumorphicToogleStyle())
            
        }
    }
}
