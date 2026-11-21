//
//  ButtonsBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 21/11/2026.
//

import SwiftUI

struct ButtonsBootcampView: View {

    @State var title: String = "Hello, World!"

    var body: some View {
        VStack {
            Text(title)
                .foregroundStyle(.white)
                .font(.title2.bold())
                .frame(maxWidth: .infinity, maxHeight: 64)
                .padding(.vertical, 16)
                .background {
                    RoundedRectangle(cornerRadius: 16)
                }
                .padding(.horizontal, 16)

            Button("Press Me!") {
                self.title = "Pressed!"
            }

            Button {
                self.title = "Saved Successfully ✅"
            } label: {
                Text("Save".uppercased())
                    .font(.title3)
                    .bold()
                    .foregroundStyle(.white)
                    .frame(width: 100, height: 48)
                    .background(
                        RoundedRectangle(cornerRadius: 16)
                            .shadow(radius: 4)
                    )
            }

            Button {
                self.title = "Like ♥️"
            } label: {
                VStack {
                    Image(systemName: "heart.fill")
                        .foregroundStyle(.red)
                        .font(.title)
                }
                .bold()
                .padding(16)
                .background(Circle().foregroundStyle(.white).shadow(radius: 6))
            }

            Button {
                self.title = "Finish 🏁"
            } label: {
                Text("Finish".uppercased())
                    .font(.caption)
                    .foregroundStyle(.gray)
                    .bold()
                    .padding()
                    .padding(.horizontal, 24)
                    .background {
                        Capsule().stroke(.gray, lineWidth: 4.0)
                    }
            }

        }
    }
}

#Preview {
    ButtonsBootcampView()
}
