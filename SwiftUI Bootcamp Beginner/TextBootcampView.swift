//
//  TextBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 20/11/2026.
//

import SwiftUI

struct TextBootcampView: View {
    var body: some View {
        Text("Hello, World! This is the SwiftUI Thinking Bottcamp.".capitalized)
            .font(.body)
            .fontWeight(.semibold)
            .bold()
            //.underline()
            //.underline(true, color: Color.red)
            .italic()
            //.strikethrough(true, color: Color.green)
            .font(.system(size: 24, weight: .semibold, design: .serif))
            //.baselineOffset(-50.0)
            //.kerning(10)
            .multilineTextAlignment(.leading)
            .foregroundStyle(.red)
            .frame(width: 200, height: 100, alignment: .leading)
            .minimumScaleFactor(0.1)
    }
}

#Preview {
    TextBootcampView()
}
