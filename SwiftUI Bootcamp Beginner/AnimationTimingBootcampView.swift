//
//  AnimationTimingBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 22/11/2026.
//

import SwiftUI

struct AnimationTimingBootcampView: View {

    @State var isAnimating: Bool = false
    let timing: Double = 10.0

    var body: some View {
        VStack {
            Button("Button \(isAnimating ? "✅" : "❌")") {
                isAnimating.toggle()
            }

            RoundedRectangle(cornerRadius: 24)
                .frame(width: isAnimating ? 350 : 50, height: 100)
                //.animation(.linear, value: isAnimating)
                //.animation(.easeIn, value: isAnimating)
                //.animation(.easeOut, value: isAnimating)
                //.animation(.easeInOut(duration: timing), value: isAnimating)
                //.animation(.spring, value: isAnimating)
                .animation(
                    //.spring(duration: 1.0, bounce: 0.5, blendDuration: 1.0),
                    .spring(
                        response: 0.5,
                        dampingFraction: 0.7,
                        blendDuration: 1.0
                    ),
                    value: isAnimating
                )

            Spacer()
        }
    }
}

#Preview {
    AnimationTimingBootcampView()
}
