//
//  NavigationStackBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 8/12/2026.
//

import SwiftUI

struct NavigationStackBootcampView: View {

    private let fruits = ["Apple", "Orange", "Banana"]

    @State private var stackPath: [String] = []

    var body: some View {
        NavigationStack(path: $stackPath) {
            ScrollView {
                VStack(spacing: 16) {

                    Button {
                        stackPath.append(contentsOf: [
                            "Coconut", "Watermelon", "Mango",
                        ])
                    } label: {
                        Text("Super Segue!")
                    }

                    ForEach(fruits, id: \.self) { fruit in
                        NavigationLink("\(fruit)".capitalized, value: fruit)
                    }

                    ForEach(0...7, id: \.self) { x in
                        NavigationLink("Click me \(x):".capitalized, value: x)
                    }

                    NavigationLink(destination: Text("Page 2")) {
                        Text("Page 2")
                    }

                    NavigationLink("qwerty", value: "qwertgfds")
                }
            }
            .navigationTitle("Navigation Stack")
            .navigationDestination(for: Int.self) { value in
                MySecondScreen(value: value)
            }
            .navigationDestination(for: String.self) { value in
                Text("2nd Screen: \(value)")
            }
        }
    }
}

struct MySecondScreen: View {

    let value: Int

    init(value: Int) {
        self.value = value
        print("INIT SCREEN: \(value)")
    }

    var body: some View {
        Text("Screen \(value)")
    }

}

#Preview {
    NavigationStackBootcampView()
}
