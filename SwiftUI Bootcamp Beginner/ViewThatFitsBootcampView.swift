//
//  ViewThatFitsBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 16/12/2026.
//

import SwiftUI

struct ViewThatFitsBootcampView: View {
    var body: some View {
        ZStack {
            Color.red.ignoresSafeArea()

            // this will display one of this based on on the space that available
            ViewThatFits {
                Text(
                    "This is some text that I would like to display to the user!"
                )
                Text("This is some text that I would like to display!")
                Text("This is some text!")
            }
        }
        .frame(height: 300)
        .padding(50)
        .font(.headline)
    }
}

#Preview {
    ViewThatFitsBootcampView()
}
