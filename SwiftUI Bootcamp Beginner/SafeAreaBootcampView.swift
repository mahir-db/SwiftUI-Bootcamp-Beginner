//
//  SafeAreaBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 21/11/2026.
//

import SwiftUI

struct SafeAreaBootcampView: View {
    var body: some View {
        ScrollView {
            VStack(
                spacing: 0,
                content: {
                    Text("The Title")
                        .font(.largeTitle.bold())
                        .frame(maxWidth: .infinity, alignment: .leading)
                    ForEach(0..<10, id: \.self) { index in
                        RoundedRectangle(cornerRadius: 24)
                            .fill(.white)
                            .frame(height: 120)
                            .shadow(
                                color: .black.opacity(0.3),
                                radius: 6,
                                x: 2,
                                y: 2
                            )
                            .padding(8)
                    }
                }
            )
        }
        .scrollIndicators(.hidden)
        .padding(.horizontal, 16)
        .background { Color.teal.ignoresSafeArea() }
    }
}

#Preview {
    SafeAreaBootcampView()
}
