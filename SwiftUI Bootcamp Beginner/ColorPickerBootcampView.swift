//
//  ColorPickerBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 27/11/2026.
//

import SwiftUI

struct ColorPickerBootcampView: View {

    @State private var backgroundColor: Color = .green

    var body: some View {
        ZStack {
            backgroundColor.ignoresSafeArea()

            ColorPicker(
                "Select a color",
                selection: $backgroundColor,
                supportsOpacity: true
            )
            .padding()
            .background(.custom)
            .bold()
            .foregroundColor(.white)
            .font(.headline)
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .padding(50)
        }
    }
}

#Preview {
    ColorPickerBootcampView()
}
