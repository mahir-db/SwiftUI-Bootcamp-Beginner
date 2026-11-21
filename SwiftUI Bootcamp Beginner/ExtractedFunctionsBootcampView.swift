//
//  ExtractedFunctionsBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 21/11/2026.
//

import SwiftUI

struct ExtractedFunctionsBootcampView: View {

    @State var backgroundColor: Color = .blue

    var body: some View {
        ZStack {
            self.backgroundColor.ignoresSafeArea()

            layoutContent
        }
    }

    var layoutContent: some View {
        VStack {
            Button {
                resetPressed()
            } label: {
                Text("Reset")
                    .font(.headline)
                    .bold()
                    .padding()
                    .padding(.horizontal)
                    .foregroundColor(.white)
                    .background(
                        Color.red.clipShape(RoundedRectangle(cornerRadius: 12))
                    )
            }

            Button {
                savePressed()
            } label: {
                Text("SAVE!")
                    .padding()
                    .padding(.horizontal)
                    .foregroundColor(.white)
                    .background(
                        Color.black.clipShape(
                            RoundedRectangle(cornerRadius: 12)
                        )
                    )
            }

        }
    }

    func savePressed() {
        self.backgroundColor = .green
    }

    func resetPressed() {
        self.backgroundColor = .blue
    }
}

#Preview {
    ExtractedFunctionsBootcampView()
}
