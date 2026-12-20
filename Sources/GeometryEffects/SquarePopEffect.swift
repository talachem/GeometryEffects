//
//  SquarePopEffect.swift
//  Tandem
//

import SwiftUI

struct SquarePopEffect: GeometryEffect {
    var intensity: CGFloat = 0.12
    var animatableData: CGFloat

    @Binding var pops: Int

    func effectValue(size: CGSize) -> ProjectionTransform {
        let scale = 1.0 + intensity * sin((animatableData) * .pi) * sin((animatableData) * .pi)
        let tx = size.width / 2 * (1 - scale)
        let ty = size.height / 2 * (1 - scale)

        let fraction = animatableData - floor(animatableData)
        if pops > 0 && (fraction < 0.01 || fraction > 0.99) {
            DispatchQueue.main.async {
                self.pops = 0
            }
        }

        return ProjectionTransform(
            CGAffineTransform(translationX: tx, y: ty)
                .scaledBy(x: scale, y: scale)
        )
    }
}

struct SquarePopModifier: ViewModifier {
    @Binding var pops: Int
    var intensity: CGFloat = 0.12

    func body(content: Content) -> some View {
        content.modifier(
            SquarePopEffect(
                intensity: intensity,
                animatableData: CGFloat(pops),
                pops: $pops
            ))
    }
}
