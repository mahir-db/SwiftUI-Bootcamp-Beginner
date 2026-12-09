//
//  ToolbarBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 8/12/2026.
//

import SwiftUI

struct ToolbarBootcampView: View {

    @State var paths: [String] = []

    var body: some View {
        NavigationStack(path: $paths) {
            ZStack {
                Color.indigo.ignoresSafeArea()
                ScrollView {
                    Text("Hello, World!")
                        .foregroundStyle(.white)
                        .font(.headline.bold())
                        .frame(maxWidth: .infinity, alignment: .leading)

                    ForEach(0..<50) { _ in
                        Rectangle()
                            .foregroundStyle(Color.black)
                            .frame(height: 200)
                            .frame(maxWidth: .infinity)
                            .clipShape(RoundedRectangle(cornerRadius: 16))
                    }
                }
                .padding(.horizontal, 16)
                .navigationTitle("Toolbar")
                .toolbar {
                    ToolbarItem(placement: .topBarLeading) {
                        Image(systemName: "heart.fill")
                    }

                    ToolbarItem(placement: .topBarTrailing) {
                        Image(systemName: "gear")
                    }
                }
                //.toolbar(.hidden)
                .toolbarBackgroundVisibility(.hidden, for: .navigationBar)
                .toolbarColorScheme(.dark, for: .navigationBar)
                //.navigationBarTitleDisplayMode(.inline)
                .toolbarTitleMenu {
                    Button {
                        paths.append("Screen 1")
                    } label: {
                        Text("Menu 1")
                    }
                    Button {
                        paths.append("Screen 2")
                    } label: {
                        Text("Menu 2")
                    }
                }
                .navigationDestination(for: String.self) { value in
                    Text("\(value)")
                }
            }
        }
    }
}

#Preview {
    ToolbarBootcampView()
}
