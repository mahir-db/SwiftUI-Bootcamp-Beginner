//
//  ImageBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 21/11/2026.
//

import SwiftUI

struct ImageBootcampView: View {
    var body: some View {
        VStack {
            Spacer()
            Image("google")
                // if you want to not use this one should added on the image it self
                //.renderingMode(.template)
                .resizable()
                //.aspectRatio(contentMode: .fit)
                .scaledToFit()
                .frame(width: 300, height: 300)
                .foregroundStyle(.red)
            Spacer()
            Image("the-rock")
                .resizable()
                //.aspectRatio(contentMode: .fit)
                .scaledToFill()
                .frame(width: 300, height: 300)
                //.clipped()
                .clipShape(
                    Circle()
                    //RoundedRectangle(cornerRadius: 24)
                    //Ellipse()
                )
            Spacer()
        }
    }
}

#Preview {
    ImageBootcampView()
}
