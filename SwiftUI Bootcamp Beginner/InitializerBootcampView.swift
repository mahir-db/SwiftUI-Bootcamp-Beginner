//
//  InitializerBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 21/11/2026.
//

import SwiftUI

struct InitializerBootcampView: View {

    let backgroundColor: Color
    let count: Int
    let title: String

    init(count: Int, fruit: Fruit) {
        self.count = count

        if fruit == .apple {
            title = "Apples"
            backgroundColor = .green
        } else {
            title = "Oranges"
            backgroundColor = .orange
        }
    }

    enum Fruit {
        case apple
        case orange
    }

    var body: some View {
        VStack(spacing: 12) {
            Text("\(count)")
                .font(.largeTitle)
                .foregroundStyle(.white)
                .underline()

            Text(title)
                .font(.headline)
                .foregroundStyle(.white)
        }
        .frame(width: 150, height: 150)
        .background(backgroundColor)
        .clipShape(Circle())
    }
}

#Preview {
    HStack {
        InitializerBootcampView(count: 100, fruit: .apple)
        InitializerBootcampView(count: 20, fruit: .orange)
    }
}
