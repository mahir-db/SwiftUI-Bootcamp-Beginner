//
//  ColorsBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 20/11/2026.
//

import SwiftUI

struct ColorsBootcampView: View {
    var body: some View {
        RoundedRectangle(cornerRadius: 16)
            //.fill(.red)
            .fill(
                //.primary
                //Color(red: 0, green: 0.1, blue: 0.3, opacity: 1.0)
                //Color(UIColor.secondarySystemBackground)
                Color("CustomColor")
            )
            .frame(width: 300, height: 200)
            //.shadow(radius: 10)
            .shadow(
                color: Color("CustomColor").opacity(0.3),
                radius: 10,
                x: 20,
                y: -20
            )
    }
}

#Preview {
    ColorsBootcampView()
}
