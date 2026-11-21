//
//  IconsBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 21/11/2026.
//

import SwiftUI

struct IconsBootcampView: View {
    var body: some View {
        Image(systemName: "person.fill.badge.plus")
            .renderingMode(.original)
            .resizable()
            //.aspectRatio(contentMode: .fit)
            //.scaledToFit()
            .scaledToFill()
            //.font(.caption)
            //.font(.system(size: 100.0, weight: .bold, design: .serif))
            .foregroundStyle(.blue)
            .frame(width: 200, height: 200)
            //.clipped()
    }
}

#Preview {
    IconsBootcampView()
}
