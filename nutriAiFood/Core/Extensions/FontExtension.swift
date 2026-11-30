//
//  FontExtension.swift
//  nutriAiFood
//
//  Created by Ulugbek Umarov on 16/09/25.
//

import SwiftUI

extension Font {
    static func appRegular(size: CGFloat) -> Font {
        .custom("SpaceGrotesk-Regular", size: size)
    }

    static func appLight(size: CGFloat) -> Font {
        .custom("SpaceGrotesk-Light", size: size)
    }

    static func appMedium(size: CGFloat) -> Font {
        .custom("SpaceGrotesk-Medium", size: size)
    }

    static func appSemiBold(size: CGFloat) -> Font {
        .custom("SpaceGrotesk-SemiBold", size: size)
    }

    static func appBold(size: CGFloat) -> Font {
        .custom("SpaceGrotesk-Bold", size: size)
    }
}
