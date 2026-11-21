//
//  GradientsBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 21/11/2026.
//

import SwiftUI

struct GradientsBootcampView: View {
    var body: some View {
        RoundedRectangle(cornerRadius: 24)
            .fill(
                //.red
                //LinearGradient(
                //    gradient: Gradient(colors: [.yellow, .red, .blue]),
                //    startPoint: .leading,
                //    endPoint: .trailing
                //)
                //RadialGradient(
                //    gradient: Gradient(colors: [.yellow, .blue]),
                //    center: .center,
                //    startRadius: 5,
                //    endRadius: 200
                //)
                AngularGradient(
                    gradient: Gradient(colors: [.red, .blue]),
                    center: .center,
                    angle: .degrees(100)
                )
            )
            .frame(width: 300, height: 200)
    }
}

#Preview {
    GradientsBootcampView()
}
