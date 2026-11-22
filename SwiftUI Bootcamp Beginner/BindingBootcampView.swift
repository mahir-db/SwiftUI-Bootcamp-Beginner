//
//  BindingBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 22/11/2026.
//

import SwiftUI

struct BindingBootcampView: View {

    @State var backgroundColor: Color = .red
    @State var title: String = "Hello, World!"
    var body: some View {
        ZStack {
            backgroundColor.ignoresSafeArea()

            VStack {
                Text(title)
                    .foregroundStyle(.white)
                    .font(.title)
                    .bold()
                ButtonView(backgroundColor: $backgroundColor, title: $title)
            }
        }
    }
}

struct ButtonView: View {
    @Binding var backgroundColor: Color
    @State var buttonColor: Color = .black
    @Binding var title: String

    var body: some View {
        Button {
            backgroundColor = .blue
            buttonColor = .teal
            title = "Updated"
        } label: {
            Text("Button".uppercased())
                .foregroundStyle(.white)
                .font(.title)
                .bold()
                .padding()
                .padding(.horizontal, 16)
                .background(buttonColor)
                .clipShape(RoundedRectangle(cornerRadius: 16))
        }

    }
}

#Preview {
    BindingBootcampView()
}
