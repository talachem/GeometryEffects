//
//  FancyPopEffect.swift
//

import Foundation
import SwiftUI

public enum SqueezeAxis: Sendable {
    case horizontal(strength: Double = 0.12)
    case vertical(strength: Double = 0.12)
}

public enum SwingDirection: Sendable {
    case left(strength: Double = 10)
    case right(strength: Double = 10)
    case up(strength: Double = 10)
    case down(strength: Double = 10)
}

struct FancyPopEffect: GeometryEffect {
    @Binding var pops: Int
    
    var squeezeDirection: SqueezeAxis
    var swing: SwingDirection

    var animatableData: CGFloat
    
    private var factorX: Double {
        switch squeezeDirection {
        case .horizontal(let strength):
            -strength
        case .vertical(let strength):
            strength
        }
    }
    
    private var factorY: Double {
        switch squeezeDirection {
        case .horizontal(let strength):
            strength
        case .vertical(let strength):
            -strength
        }
    }
    
    private var swingX: Double {
        switch swing {
        case .left(let strength):
            -strength
        case .right(let strength):
            strength
        case .up, .down:
            0
        }
    }
    
    private var swingY: Double {
        switch swing {
        case .left, .right:
            0
        case .up(let strength):
            -strength
        case .down(let strength):
            strength
        }
    }

    func effectValue(size: CGSize) -> ProjectionTransform {
        let envelope = sin(animatableData * .pi) * sin(animatableData * .pi)
        let scaleX = 1.0 + factorX * envelope
        let scaleY = 1.0 + factorY * envelope
        
        let tx = size.width / 2 * (1 - scaleX) + swingX * envelope
        let ty = size.height / 2 * (1 - scaleY) + swingY * envelope

        let fraction = animatableData - floor(animatableData)
        if pops > 0 && (fraction < 0.01 || fraction > 0.99) {
            DispatchQueue.main.async {
                self.pops = 0
            }
        }

        return ProjectionTransform(
            CGAffineTransform(translationX: tx, y: ty)
                .scaledBy(x: scaleX, y: scaleY)
        )
    }
}

struct FancyPopModifier: ViewModifier {
    @Binding var pops: Int
    var squeezeDirection: SqueezeAxis
    var swing: SwingDirection

    func body(content: Content) -> some View {
        content.modifier(
            FancyPopEffect(
                pops: $pops,
                squeezeDirection: squeezeDirection,
                swing: swing,
                animatableData: CGFloat(pops)
            )
        )
    }
}
