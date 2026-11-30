//
//  CustomCircularButton.swift
//  nutriAiFood
//
//  Created by Ulugbek Umarov on 19/09/25.
//

import SwiftUI

extension LinearGradient {
    init(_ colors: Color...){
        self.init(gradient:Gradient(colors: colors),startPoint: .topLeading,endPoint: .bottomTrailing)
    }
}

struct ToogleBackground<S:Shape>:View{
    var isHighlighted:Bool
    var shape:S
    
    var body: some View{
        ZStack{
            if isHighlighted {
                shape
                    .fill(LinearGradient(AppColors.orangeEnd,AppColors.orangeStart))
                    .overlay(shape.stroke(LinearGradient(AppColors.orangeStart,AppColors.orangeEnd),lineWidth: 4))
                    .shadow(color:AppColors.darkStart,radius: 10,x: 5,y:5)
                    .shadow(color:AppColors.darkEnd,radius: 10,x: -5,y:-5)

            }else {
                shape
                    .fill(LinearGradient(AppColors.darkStart,AppColors.darkEnd))
                    .shadow(color:AppColors.darkStart,radius: 10,x: -10,y:-10)
                    .shadow(color:AppColors.darkEnd,radius: 10,x: 8,y:8)

            }
        }
    }
}

struct NeumorphicToogleStyle : ToggleStyle{
    func makeBody(configuration:Configuration) -> some View{
        Button(action:{
            configuration.isOn.toggle()
        }){
            configuration.label
                .padding(20)
                .containerShape(Circle())
                .background(
                    ToogleBackground(isHighlighted: configuration.isOn, shape: Circle())
                )
        }
        .buttonStyle(PlainButtonStyle())
    }
}

struct DarkBackground<S:Shape>:View{
    var isHighlighted:Bool
    var shape:S
    
    var body: some View{
        ZStack{
            if isHighlighted {
                shape
                    .fill(LinearGradient(AppColors.darkEnd,AppColors.darkStart))
                    .shadow(color:AppColors.darkStart,radius: 10,x: 5,y:5)
                    .shadow(color:AppColors.darkEnd,radius: 10,x: -5,y:-5)

            }else {
                shape
//                    .fill(LinearGradient(AppColors.darkStart,AppColors.darkEnd))
                    .fill(AppColors.thunder)
                    .shadow(color:AppColors.darkStart,radius: 10,x: -10,y:-10)
                    .shadow(color:AppColors.darkEnd,radius: 10,x: 8,y:10)

            }
        }
    }
}

struct NeumorfismCircleStyle : ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding(20)
            .containerShape(Circle())
            .background(
                DarkBackground(isHighlighted: configuration.isPressed, shape: Circle())
            )
            .animation(nil,value: configuration.isPressed)
    }
}



struct CustomCircularButton: View {
    let icon: Image?
    let action: () -> Void

    private init(icon: Image? = nil,
                 action: @escaping () -> Void)
    {
        self.icon = icon
        self.action = action
    }


    static func elevated(icon: Image? = nil,
                         size: CGFloat = 40,
                         action: @escaping () -> Void) -> CustomCircularButton
    {
        return CustomCircularButton(icon: icon, action: action)
    }

    static func outlined(icon: Image? = nil,
                         size: CGFloat = 40,
                         action: @escaping () -> Void) -> CustomCircularButton
    {
        return CustomCircularButton(icon: icon,action: action)
    }

    var body: some View {
        Button(action: action) {
            Image(systemName: "heart.fill")
                .foregroundStyle(AppColors.silver)
        }
        .buttonStyle(NeumorfismCircleStyle())
    }
}

struct MyCustomButton_Previews: PreviewProvider {
    static var previews: some View {
        ZStack {
            Color(.silverSand).edgesIgnoringSafeArea(.all)

            VStack(spacing: 40) {
                CustomCircularButton.elevated(icon: Image(systemName: "heart.fill")) {
                    print("Elevated tapped")
                }

                CustomCircularButton.outlined(icon: Image(systemName: "heart")) {
                    print("Outlined tapped")
                }
            }
        }
        .previewLayout(.sizeThatFits)
    }
}
