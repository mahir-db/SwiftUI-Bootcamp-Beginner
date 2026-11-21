//
//  ScrollViewBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 21/11/2026.
//

import SwiftUI

struct ScrollViewBootcampView: View {
    var body: some View {
        ScrollView {
            LazyVStack {
                ForEach(0..<7, id: \.self) { row in
                    ScrollView(.horizontal) {
                        LazyHStack {
                            ForEach(0..<7, id: \.self) { column in
                                RoundedRectangle(cornerRadius: 16)
                                    //.foregroundStyle(.blue)
                                    .foregroundStyle(
                                        [
                                            .blue, .red, .green, .yellow,
                                            .custom, .gray, .orange,
                                        ].randomElement()!
                                    )
                                    .frame(width: 160, height: 100)
                                    .padding(.horizontal, 8)
                                    .shadow(
                                        color: .black.opacity(0.3),
                                        radius: 4.0
                                    )
                                    .overlay(
                                        alignment: .center,
                                        content: {
                                            Text(
                                                "R \(row + 1) • C \(column + 1)"
                                            )
                                            .font(.title)
                                            .bold()
                                            .foregroundStyle(.white)
                                        }
                                    )
                            }
                        }
                        .padding(.horizontal, 8)
                    }
                    .scrollIndicators(.hidden)
                }
                .padding(.vertical, 8)
            }
        }
    }
}

#Preview {
    ScrollViewBootcampView()
}
