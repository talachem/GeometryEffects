//
//  PopEffect.swift
//

import SwiftUI

public enum Direction: Sendable {
    case up, down

    var value: CGFloat {
        switch self {
        case .up: -1
        case .down: 1
        }
    }
}

struct PopEffect: GeometryEffect {
    var intensity: CGFloat = 0.12
    var direction: Direction = .down
    var animatableData: CGFloat

    @Binding var pops: Int

    func effectValue(size: CGSize) -> ProjectionTransform {
        let scale = 1.0 - direction.value * intensity * sin(animatableData * .pi)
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

struct PopModifier: ViewModifier {
    @Binding var pops: Int
    var intensity: CGFloat = 0.12
    var direction: Direction = .down

    func body(content: Content) -> some View {
        content.modifier(PopEffect(intensity: intensity, direction: direction, animatableData: CGFloat(pops), pops: $pops))
    }
}
