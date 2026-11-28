//
//  DarkModeBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 28/11/2026.
//

import SwiftUI

struct DarkModeBootcampView: View {

    @Environment(\.colorScheme) var colorScheme

    var body: some View {
        NavigationStack{
            ScrollView {
                VStack(spacing: 20) {
                    Text("This color is PRIMARY")
                        .foregroundStyle(.primary)
                    Text("This color is SECONDARY")
                        .foregroundStyle(.secondary)
                    Text("This color is BLACK")
                        .foregroundStyle(.black)
                    Text("This color is WHITE")
                        .foregroundStyle(.white)
                    Text("This color is RED")
                        .foregroundStyle(.red)
                    Text("This color is globally adaptive!")
                        .foregroundStyle(Color("AdaptiveColor"))
                    Text("This color is locally adaptive!")
                        .foregroundStyle(
                            colorScheme == .light ? .green : .yellow
                        )
                }
            }
            .navigationTitle("Dark Mode Bootcamp")
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(
                colorScheme == .light ? .green.opacity(0.5) : .red.opacity(0.5)
            )
        }
    }
}

#Preview("Light Mode") {
    DarkModeBootcampView().preferredColorScheme(.light)
}

#Preview("Dark Mode") {
    DarkModeBootcampView().preferredColorScheme(.dark)
}
