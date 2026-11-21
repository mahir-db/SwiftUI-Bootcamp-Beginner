//
//  StateBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 21/11/2026.
//

import SwiftUI

struct StateBootcampView: View {

    @State var backgroundColor: Color = Color.teal
    @State var title: String = "Hello, World!"
    @State var count: Int = 0

    var body: some View {
        ZStack {
            self.backgroundColor.ignoresSafeArea()
            VStack {
                VStack {
                    Text(title)
                        .font(.title)
                        .foregroundStyle(.white)
                    Text("Count \(count)")
                        .font(.largeTitle)
                        .bold()
                        .foregroundStyle(.white)
                }
                .padding(.vertical, 16)
                .frame(maxWidth: .infinity)
                .background(
                    Color.custom.clipShape(RoundedRectangle(cornerRadius: 16))
                )
                .padding(.horizontal, 16)
                .padding(.bottom, 16)

                HStack {
                    Button {
                        self.count += 1
                        self.title = "blue".uppercased()
                        self.backgroundColor = .green
                    } label: {
                        Text("Adding +")
                            .font(.headline)
                            .foregroundStyle(.white)
                            .padding()
                            .padding(.horizontal, 16)
                            .frame(maxWidth: .infinity)
                            .background(
                                Color.blue.clipShape(
                                    RoundedRectangle(cornerRadius: 16)
                                )
                            )
                    }

                    Button {
                        self.count -= 1
                        self.title = "red".uppercased()
                        self.backgroundColor = .yellow
                    } label: {
                        Text("Removing -")
                            .font(.headline)
                            .foregroundStyle(.white)
                            .padding()
                            .padding(.horizontal, 16)
                            .frame(maxWidth: .infinity)
                            .background(
                                Color.red.clipShape(
                                    RoundedRectangle(cornerRadius: 16)
                                )
                            )
                    }

                }
                .padding(.horizontal, 16)
            }
        }
    }
}

#Preview {
    StateBootcampView()
}
