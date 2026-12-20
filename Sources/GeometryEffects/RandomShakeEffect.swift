//
//  RandomShakeEffect.swift
//  Continue
//

import SwiftUI

struct RandomShakeEffect: GeometryEffect {
    var intensity: CGFloat = 10
    var animatableData: CGFloat

    @Binding var shakes: Int

    func effectValue(size: CGSize) -> ProjectionTransform {
        let fraction = animatableData - floor(animatableData)
        if shakes > 0 && (fraction < 0.01 || fraction > 0.99) {
            DispatchQueue.main.async {
                self.shakes = 0
            }
        }

        // Discrete step per shake "tick" so direction/magnitude jumps randomly,
        // but stays stable within a single interpolation frame.
        let seed = Int.random(in: 1..<100)
        var rng = SplitMix64(seed: UInt64(seed))

        let angle = CGFloat.random(in: 0..<(2 * .pi), using: &rng)
        let magnitude = intensity * CGFloat.random(in: 0.5...1.2, using: &rng)
        let envelope = sin(animatableData * .pi) // fades in/out over the cycle

        let dx = cos(angle) * magnitude * envelope
        let dy = sin(angle) * magnitude * envelope

        return ProjectionTransform(CGAffineTransform(translationX: dx, y: dy))
    }
}

public struct RandomShakeModifier: ViewModifier {
    @Binding var shakes: Int
    var intensity: CGFloat = 10

    public func body(content: Content) -> some View {
        content.modifier(RandomShakeEffect(intensity: intensity, animatableData: CGFloat(shakes), shakes: $shakes))
    }
}

// Deterministic, seedable RNG (Swift's default RNG isn't seedable)
struct SplitMix64: RandomNumberGenerator {
    private var state: UInt64

    init(seed: UInt64) {
        self.state = seed
    }

    mutating func next() -> UInt64 {
        state = state &+ 0x9E3779B97F4A7C15
        var z = state
        z = (z ^ (z >> 30)) &* 0xBF58476D1CE4E5B9
        z = (z ^ (z >> 27)) &* 0x94D049BB133111EB
        return z ^ (z >> 31)
    }
}
