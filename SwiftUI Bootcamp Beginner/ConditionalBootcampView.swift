//
//  ConditionalBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 22/11/2026.
//

import SwiftUI

struct ConditionalBootcampView: View {

    @State var showCircle: Bool = false
    @State var showRectangle: Bool = false
    @State var isLoading: Bool = false

    var body: some View {
        VStack(spacing: 16) {

            Button("IS LOADING: \(isLoading ? "✅" : "❌")") {
                isLoading.toggle()
            }

            if isLoading {
                ProgressView()
            } else {

            }

            Divider()

            Button("Circle Button  \(showCircle ? "✅" : "❌")") {
                showCircle.toggle()
            }

            Divider()

            Button("Rectangle Button  \(showRectangle ? "✅" : "❌")") {
                showRectangle.toggle()
            }

            Divider()

            if showCircle { Circle().frame(width: 100, height: 100) }

            if showRectangle { Rectangle().frame(width: 100, height: 100) }

            if showCircle || showRectangle {
                RoundedRectangle(cornerRadius: 24.0)
                    .frame(width: 200, height: 100)
            }

            Spacer()
        }
    }
}

#Preview {
    ConditionalBootcampView()
}
