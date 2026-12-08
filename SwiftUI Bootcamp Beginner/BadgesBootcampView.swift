//
//  BadgesBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 8/12/2026.
//

import SwiftUI

struct BadgesBootcampView: View {
    var body: some View {
        VStack {
            List {
                Text("Hello, world!")
                    .badge(5)
                Text("Hello, world!")
                Text("Hello, world!")
                Text("Hello, world!")
            }
            TabView {
                Color.red
                    .tabItem {
                        Image(systemName: "heart.fill")
                        Text("Hello")
                    }
                    .badge("NEW")

                Color.green
                    .tabItem {
                        Image(systemName: "heart.fill")
                        Text("Hello")
                    }

                Color.blue
                    .tabItem {
                        Image(systemName: "heart.fill")
                        Text("Hello")
                    }
                    .badge("7")
            }
        }
    }
}

#Preview {
    BadgesBootcampView()
}
