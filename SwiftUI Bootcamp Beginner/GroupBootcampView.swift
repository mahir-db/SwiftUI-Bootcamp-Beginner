//
//  GroupBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 9/12/2026.
//

import SwiftUI

struct GroupBootcampView: View {
    var body: some View {
        VStack(spacing: 48) {
            Text("Hello, World!")

            Group {
                Text("Hello, World!")
                Text("Hello, World!")
            }
            .foregroundStyle(.blue)
            .font(.headline)
        }
        .foregroundStyle(.green)
        .font(.title.bold())
    }
}

#Preview {
    GroupBootcampView()
}
