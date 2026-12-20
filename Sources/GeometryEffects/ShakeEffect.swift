//
//  ShakeEffect.swift
//  Continue
//

import SwiftUI

// MARK: - Shake

struct ShakeEffect: GeometryEffect {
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

        return ProjectionTransform(
            CGAffineTransform(translationX: intensity * sin(animatableData * .pi * 2), y: 0)
        )
    }
}

struct ShakeModifier: ViewModifier {
    @Binding var shakes: Int
    var intensity: CGFloat = 10

    func body(content: Content) -> some View {
        content.modifier(ShakeEffect(intensity: intensity, animatableData: CGFloat(shakes), shakes: $shakes))
    }
}

struct ShakeOnTapModifier: ViewModifier {
    @State private var shakes: Int = 0

    func body(content: Content) -> some View {
        content
            .simultaneousGesture(
                TapGesture()
                    .onEnded { _ in
                        withAnimation {
                            shakes += 2
                        }
                    }
            )
            .shake(with: $shakes)
    }
}
