//
//  OnAppearBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 28/11/2026.
//

import SwiftUI

struct OnAppearBootcampView: View {

    @State private var text: String = "Hello, World!"
    @State private var count: Int = 0

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack {
                    Text(text)
                    ForEach(1..<50, id: \.self) { number in
                        RoundedRectangle(cornerRadius: 24)
                            .frame(height: 200)
                            .padding(.horizontal, 16)
                            .onAppear {
                                count += 1
                            }
                            .onDisappear {
                                count -= 1
                            }
                    }
                }
            }
            .navigationTitle("On Appear \(count)")
            .onAppear {
                DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                    text = "I'm on my way!"
                }
            }
            .onDisappear {
                DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                    text = "Hello, World!"
                }
            }
        }
    }
}

#Preview {
    OnAppearBootcampView()
}
