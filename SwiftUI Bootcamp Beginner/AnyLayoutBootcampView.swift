//
//  AnyLayoutBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 9/12/2026.
//

import SwiftUI

struct AnyLayoutBootcampView: View {

    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    @Environment(\.verticalSizeClass) private var verticalSizeClass

    var body: some View {
        ZStack {
            Color.indigo.ignoresSafeArea()

            VStack(spacing: 24) {

                Text("Horizontal: \(horizontalSizeClass.debugDescription)")
                Text("Vertical: \(verticalSizeClass.debugDescription)")
                Text("Hello, World!")

                let layout: AnyLayout =
                    horizontalSizeClass == .compact
                    ? AnyLayout(VStackLayout()) : AnyLayout(HStackLayout())

                HStack {
                    Text("AnyLayout")
                        .font(.largeTitle.bold())

                    Spacer()
                }

                layout {
                    Text("Apple")
                    Text("Banana")
                    Text("Orange")
                }

                HStack {
                    Text("If Else (Conditional)")
                        .font(.largeTitle.bold())

                    Spacer()
                }

                if horizontalSizeClass == .compact {
                    VStack {
                        Text("Apple")
                        Text("Banana")
                        Text("Orange")
                    }
                } else {
                    HStack {
                        Text("Apple")
                        Text("Banana")
                        Text("Orange")
                    }
                }
            }
            .foregroundStyle(.white)
        }
    }
}

#Preview {
    AnyLayoutBootcampView()
}
