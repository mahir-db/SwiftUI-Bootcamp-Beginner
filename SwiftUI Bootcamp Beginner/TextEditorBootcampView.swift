//
//  TextEditorBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 26/11/2026.
//

import SwiftUI

struct TextEditorBootcampView: View {

    @State private var textEditorText: String = "Hello, World!"
    @State private var savedText: String = ""

    var body: some View {
        ZStack {
            NavigationView {
                ScrollView {
                    VStack {
                        TextEditor(text: $textEditorText)
                            .frame(height: 260)
                            .padding(12)
                            .foregroundStyle(.black)
                            .bold()
                            .font(.headline)
                            .scrollContentBackground(.hidden)
                            .background(.gray.opacity(0.7))
                            .clipShape(RoundedRectangle(cornerRadius: 24))
                            .padding(.bottom, 8)
                        Button {
                            savedText = textEditorText
                        } label: {
                            Text("Save".uppercased())
                                .font(.title3)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .bold()
                                .foregroundColor(.white)
                                .background(Color.blue)
                                .cornerRadius(16)
                        }

                        if savedText.isEmpty == false {
                            RoundedRectangle(cornerRadius: 16)
                                .padding(.top, 16)
                                .frame(height: 250)
                                .foregroundColor(.gray.opacity(0.3))
                                .overlay(alignment: .topLeading) {
                                    Text(savedText)
                                        .padding()
                                        .padding(.top, 12)
                                        .frame(
                                            maxWidth: .infinity,
                                            maxHeight: .infinity,
                                            alignment: .topLeading
                                        )
                                }
                        }

                        //Spacer()

                    }
                }
                .navigationTitle("Text Editor Bootcamp🗝️")
                .padding(.horizontal, 16)
            }
        }
    }
}

#Preview {
    TextEditorBootcampView()
}
