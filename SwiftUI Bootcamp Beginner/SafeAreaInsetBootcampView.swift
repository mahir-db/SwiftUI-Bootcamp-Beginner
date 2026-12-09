//
//  SafeAreaInsetBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 9/12/2026.
//

import SwiftUI

struct SafeAreaInsetBootcampView: View {
    var body: some View {
        NavigationStack {
            List(0..<7) { _ in
                Rectangle()
                    .frame(height: 160)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
            }
            .navigationTitle("Safe Area Insets")
            .navigationBarTitleDisplayMode(.inline)
            //.overlay(
            //    Text("Hi")
            //        .frame(maxWidth: .infinity)
            //        .background(Color.yellow),
            //    alignment: .bottom
            //)
            .safeAreaInset(edge: .top, alignment: .leading, spacing: nil) {
                Rectangle()
                    .frame(width: 48, height: 48)
                    .foregroundColor(.red)
                    .clipShape(Circle())
                    .padding()
            }
            .safeAreaInset(
                edge: .bottom,
                alignment: .trailing,
                content: {
                    Rectangle()
                        .frame(width: 48, height: 48)
                        .foregroundColor(.blue)
                        .clipShape(Circle())
                        .padding()
                        .overlay {
                            Image(systemName: "house.fill")
                                .foregroundStyle(.white)
                        }
                }
            )
            .safeAreaInset(edge: .bottom, alignment: .trailing, spacing: nil) {
                Text("Hi")
                    .frame(maxWidth: .infinity)
                    //.padding()
                    .background(Color.yellow.edgesIgnoringSafeArea(.bottom))
                    //.clipShape(Circle())
                    //.padding()
                    .font(.headline)
            }
        }
    }
}

#Preview {
    SafeAreaInsetBootcampView()
}
