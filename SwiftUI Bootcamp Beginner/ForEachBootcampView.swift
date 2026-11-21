//
//  ForEachBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 21/11/2026.
//

import SwiftUI

struct ForEachBootcampView: View {

    let data: [String] = ["Hi", "Hey", "Hello"]
    let myString: String = "✋"

    var body: some View {
        VStack {
            Spacer()
            ForEach(data.indices, id: \.self) { index in
                Text("\(data[index]): \(index)")
            }
            Spacer()
            ForEach(0..<10, id: \.self) { index in
                Circle()
                    .frame(height: 50)
            }
            Spacer()
        }
    }
}

#Preview {
    ForEachBootcampView()
}
