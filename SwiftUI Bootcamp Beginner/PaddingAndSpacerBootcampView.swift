//
//  PaddingAndSpacerBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 21/11/2026.
//

import SwiftUI

struct PaddingAndSpacerBootcampView: View {
    var body: some View {
        VStack(alignment: .leading) {
            Text("Hello, World!")
                .font(.largeTitle)
                .fontWeight(.semibold)
                .padding(.bottom, 20)

            Text(
                "This is the description of what we will do on this screen. It is multiple lines and we will align the text to the leading edge."
            )
        }
        .padding()
        .padding(.vertical, 12)
        .background(
            Color.white
                .cornerRadius(16)
                .shadow(
                    color: Color.black.opacity(0.3),
                    radius: 6,
                    x: 0.0,
                    y: 2
                )
        )
        .padding(.horizontal, 16)
    }
}

#Preview {
    PaddingAndSpacerBootcampView()
}
