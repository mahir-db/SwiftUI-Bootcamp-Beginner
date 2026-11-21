//
//  SpacerBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 21/11/2026.
//

import SwiftUI

struct SpacerBootcampView: View {
    var body: some View {
            VStack {
                HStack(spacing: 0) {
                    Image(systemName: "xmark")
                    Spacer()
                    Image(systemName: "gear")
                }
                .font(.title)
                //.background(Color.yellow)
                .padding(.horizontal)
                //.background(Color.blue)
                
                Spacer()
                
                Rectangle()
                    .frame(height: 55)
                
            }
            //.background(Color.yellow)
        }
}

#Preview {
    SpacerBootcampView()
}
