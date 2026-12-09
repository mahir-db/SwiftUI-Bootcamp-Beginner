//
//  AnimationUpdatedBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 9/12/2026.
//

import SwiftUI

struct AnimationUpdatedBootcampView: View {

    @State var animate1: Bool = false
    @State var animate2: Bool = false

    var body: some View {
        ZStack {
            VStack(spacing: 32) {
                Button {
                    animate1.toggle()
                } label: {
                    Text("Animation 1")
                        .font(.headline.bold())
                        .padding()
                        .padding(.horizontal, 16)
                        .foregroundStyle(.white)
                        .background(Color.indigo)
                }
                .clipShape(.capsule)

                Button {
                    animate2.toggle()
                } label: {
                    Text("Animation 2")
                        .font(.headline.bold())
                        .padding()
                        .padding(.horizontal, 16)
                        .foregroundStyle(.white)
                        .background(Color.green)
                }
                .clipShape(.capsule)

                ZStack {
                    Rectangle()
                        .frame(width: 150, height: 150)
                        .foregroundStyle(Color.red)
                        .frame(
                            maxWidth: .infinity,
                            alignment: animate1 ? .leading : .trailing
                        )
                        .background(Color.blue)
                        .frame(
                            maxHeight: .infinity,
                            alignment: animate2 ? .bottom : .top
                        )
                        .background(Color.orange)
                }
                .animation(.spring, value: animate1)
                .animation(.linear(duration: 5), value: animate2)
            }
        }
    }
}

#Preview {
    AnimationUpdatedBootcampView()
}
