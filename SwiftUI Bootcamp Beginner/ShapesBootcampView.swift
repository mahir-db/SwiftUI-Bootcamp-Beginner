//
//  ShapesBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 20/11/2026.
//

import SwiftUI

struct ShapesBootcampView: View {
    var body: some View {
        VStack {
            Spacer()
            Circle()
                //.fill(.red)
                //.foregroundStyle(Color.blue)
                //.stroke()
                //.stroke(.red)
                //.stroke(.blue, lineWidth: 20)
                //.stroke(.orange, style: StrokeStyle(lineWidth: 30, lineCap: .round, dash: [30]))
                .trim(from: 0.2, to: 1.0)
                .stroke(.purple, lineWidth: 30)
                .frame(width: 200, height: 200)

            Spacer()

            Rectangle()
                .foregroundStyle(.red)
                .frame(width: 200, height: 100)

            Spacer()

            Ellipse()
                .foregroundStyle(.indigo)
                .frame(width: 200, height: 100)

            Spacer()

            Capsule(style: .circular)
                .trim(from: 0.2, to: 1.0)
                .stroke(.green, lineWidth: 30)
                .frame(width: 200, height: 100)

            Spacer()

            RoundedRectangle(cornerRadius: 16)
                .foregroundStyle(.yellow)
                .frame(width: 200, height: 100)

            Spacer()
        }
    }
}

#Preview {
    ShapesBootcampView()
}
