//
//  NavigationViewBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 22/11/2026.
//

import SwiftUI

struct NavigationViewBootcampView: View {
    var body: some View {
        NavigationView {
            ScrollView {
                NavigationLink("Hello World!") {
                    MyOtherScreen()
                }

                Text("Hello, World!")
                Text("Hello, World!")
                Text("Hello, World!")
                RoundedRectangle(cornerRadius: 24)
                    .frame(height: 900)
                    .padding(.horizontal, 16)
            }
            .navigationTitle("All Inboxes")
            //.navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItemGroup(placement: .topBarLeading) {
                    HStack(spacing: 12) {
                        Button {
                            // Person action
                        } label: {
                            Image(systemName: "person.fill")
                        }

                        Button {
                            // Flame action
                        } label: {
                            Image(systemName: "flame.fill")
                        }
                    }
                }
                ToolbarItemGroup(placement: .topBarTrailing) {
                    NavigationLink {
                        MyOtherScreen()
                    } label: {
                        Image(systemName: "gear")
                            .foregroundStyle(.red)
                    }

                }
            }
            .toolbarVisibility(.hidden, for: ToolbarPlacement.statusBar)
        }
    }
}

struct MyOtherScreen: View {

    @Environment(\.presentationMode) var presentationMode

    var body: some View {
        ZStack {
            Color.custom.ignoresSafeArea()
                .navigationTitle("Green Screen!")
                .toolbarColorScheme(.dark, for: .navigationBar)
                .tint(.white)
            //.navigationBarHidden(true)

            VStack {
                Button("BACK BUTTON") {
                    presentationMode.wrappedValue.dismiss()
                }
                .bold()
                .foregroundStyle(.white)
                .padding(20)
                .background(.black)
                .clipShape(RoundedRectangle(cornerRadius: 16))

                NavigationLink(
                    "This is a link 3rd View",
                    destination: Text("3rd screen!")
                )
                .tint(.white)
            }
        }
    }
}

#Preview {
    NavigationViewBootcampView()
}
