//
//  JumpEffect.swift
//

import SwiftUI

struct JumpEffect: GeometryEffect {
    var height: CGFloat = 12
    var animatableData: CGFloat

    @Binding var jumps: Int

    func effectValue(size: CGSize) -> ProjectionTransform {
        let jumpHeight = -height * sin(animatableData * .pi) * sin(animatableData * .pi) * exp(-animatableData)

        let fraction = animatableData - floor(animatableData)
        if jumps > 0 && (fraction < 0.01 || fraction > 0.99) {
            DispatchQueue.main.async {
                self.jumps = 0
            }
        }

        return ProjectionTransform(
            CGAffineTransform(translationX: 0, y: jumpHeight)
        )
    }
}

struct JumpModifier: ViewModifier {
    @Binding var jumps: Int
    var height: CGFloat = 12

    func body(content: Content) -> some View {
        content.modifier(JumpEffect(height: height, animatableData: CGFloat(jumps), jumps: $jumps))
    }
}
