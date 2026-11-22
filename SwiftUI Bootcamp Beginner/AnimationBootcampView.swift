//
//  AnimationBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 22/11/2026.
//

import SwiftUI

struct AnimationBootcampView: View {

    @State var isAnimated: Bool = false

    var body: some View {
        VStack {
            Button("Button \(isAnimated ? "✅" : "❌")") {
                //withAnimation(.default) {
                //withAnimation(.default.delay(2.0)) {
                //withAnimation(.default.repeatForever()) {
                withAnimation(.default.repeatCount(7, autoreverses: true)) {
                    isAnimated.toggle()
                }
            }

            RoundedRectangle(cornerRadius: isAnimated ? 50 : 24)
                .fill(isAnimated ? .red : .green)
                .frame(
                    width: isAnimated ? 100 : 300,
                    height: isAnimated ? 100 : 300
                )
                .rotationEffect(Angle(degrees: isAnimated ? 360 : 0))
                .offset(y: isAnimated ? 333 : 0)
            //.animation(.default.repeatForever(), value: isAnimated)

            Spacer()
        }
    }
}

#Preview {
    AnimationBootcampView()
}
