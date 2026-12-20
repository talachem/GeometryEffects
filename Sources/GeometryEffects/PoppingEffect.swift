//
//  PoppingEffect.swift
//  Continue
//

import SwiftUI

struct PoppingEffect: GeometryEffect {
    var scale: CGFloat = 0.01
    var animatableData: CGFloat

    @Binding var pops: Int

    func effectValue(size: CGSize) -> ProjectionTransform {
        let scaleEffect = 1 + scale * sin(animatableData * .pi) * sin(animatableData * .pi) * exp(-animatableData)

        let tx = size.width / 2 * (1 - scaleEffect)
        let ty = size.height / 2 * (1 - scaleEffect)

        
        let fraction = animatableData - floor(animatableData)
        if pops > 0 && (fraction < 0.01 || fraction > 0.99) {
            DispatchQueue.main.async {
                self.pops = 0
            }
        }

        return ProjectionTransform(
            CGAffineTransform(translationX: tx, y: ty)
                .scaledBy(x: scaleEffect, y: scaleEffect)
        )
    }
}

struct PoppingModifier: ViewModifier {
    @Binding var pops: Int
    var scale: CGFloat = 0.01

    func body(content: Content) -> some View {
        content.modifier(PoppingEffect(scale: scale, animatableData: CGFloat(pops), pops: $pops))
    }
}
