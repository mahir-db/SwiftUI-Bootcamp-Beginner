//
//  ExtractSubviewsBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 21/11/2026.
//

import SwiftUI

struct ExtractSubviewsBootcampView: View {
    var body: some View {
        ZStack {
            Color.blue.ignoresSafeArea(.all)

            contentLayout
        }
    }

    var contentLayout: some View {
        HStack {
            MyItem(title: "Apples", count: 1, color: .green)
            MyItem(title: "Oranges", count: 24, color: .orange)
            MyItem(title: "Bananas", count: 7, color: .yellow)
        }
        .padding(.horizontal, 16)
    }
}

#Preview {
    ExtractSubviewsBootcampView()
}

struct MyItem: View {
    let title: String
    let count: Int
    let color: Color

    var body: some View {
        VStack {
            Text("\(count)")
                .font(.largeTitle)
                .bold()
            Text(title)
                .font(.title3)
                .bold()
        }
        .frame(maxWidth: .infinity)
        .padding()
        .foregroundStyle(.white)
        .background(color)
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}
