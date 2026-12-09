//
//  MenuBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 9/12/2026.
//

import SwiftUI

struct MenuBootcampView: View {
    var body: some View {
        Menu("Click here!") {
            Button("One") {

            }
            Button("Two") {

            }
            Button("Three") {

            }
            Button("Four") {

            }
        }
        .padding()
        .foregroundStyle(.white)
        .background(.black)
        .padding()
        .navigationTitle("Menu")
    }
}

#Preview {
    MenuBootcampView()
}
