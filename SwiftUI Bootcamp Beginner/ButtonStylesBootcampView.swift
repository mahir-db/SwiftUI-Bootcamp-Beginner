//
//  ButtonStylesBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 8/12/2026.
//

import SwiftUI

struct ButtonStylesBootcampView: View {
    var body: some View {
        VStack {
            Button {

            } label: {
                Text("Button Title")
                    .frame(height: 56)
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .buttonBorderShape(.capsule)
            //.buttonBorderShape(.roundedRectangle(radius: 20))
            .controlSize(.extraLarge)

            Button("Button Title") {

            }
            .frame(height: 55)
            .frame(maxWidth: .infinity)
            .buttonStyle(.plain)
            .buttonStyle(.borderedProminent)
            .controlSize(.large)

            Button("Button Title") {

            }
            .frame(height: 55)
            .frame(maxWidth: .infinity)
            .controlSize(.regular)
            .buttonStyle(.bordered)
            .buttonStyle(.borderedProminent)

            Button("Button Title") {

            }
            .frame(height: 55)
            .frame(maxWidth: .infinity)
            .buttonStyle(.borderedProminent)
            .controlSize(.small)

            Button("Button Title") {

            }
            .frame(height: 55)
            .frame(maxWidth: .infinity)
            //.buttonStyle(.borderless)
            .buttonStyle(.borderedProminent)
            .controlSize(.mini)

        }
        .padding()
    }
}

#Preview {
    ButtonStylesBootcampView()
}
