//
//  ViewExtension.swift
//  GeometryEffects
//

import Foundation
import SwiftUI

public extension View {
    func fancyEffect(
        pops: Binding<Int>,
        squeezeDirection: SqueezeAxis,
        swing: SwingDirection,
    ) -> some View {
        modifier(
            FancyPopModifier(
                pops: pops,
                squeezeDirection: squeezeDirection,
                swing: swing,
            )
        )
    }
    
    func jump(with value: Binding<Int>, to height: CGFloat = 12) -> some View {
        modifier(JumpModifier(jumps: value, height: height))
    }
    
    func pop(
        with value: Binding<Int>,
        at intensity: CGFloat = 0.12,
        direction: Direction = .down
    ) -> some View {
        modifier(PopModifier(pops: value, intensity: intensity, direction: direction))
    }
    
    func popping(with value: Binding<Int>, to scale: CGFloat = 0.01) -> some View {
        modifier(PoppingModifier(pops: value, scale: scale))
    }
    
    func randomShake(with value: Binding<Int>, at intensity: CGFloat = 10) -> some View {
        modifier(RandomShakeModifier(shakes: value, intensity: intensity))
    }
    
    func shake(with value: Binding<Int>, at intensity: CGFloat = 10) -> some View {
        modifier(ShakeModifier(shakes: value, intensity: intensity))
    }

    func shakeOnTap() -> some View {
        modifier(ShakeOnTapModifier())
    }
    
    func squarePop(
        with value: Binding<Int>,
        at intensity: CGFloat = 0.12,
    ) -> some View {
        modifier(SquarePopModifier(pops: value, intensity: intensity))
    }
}
