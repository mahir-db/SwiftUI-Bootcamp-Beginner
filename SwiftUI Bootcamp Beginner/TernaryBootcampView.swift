//
//  TernaryBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 22/11/2026.
//

import SwiftUI

struct TernaryBootcampView: View {

    @State var isStartingState: Bool = false

    var body: some View {
        VStack {
            Button {
                isStartingState.toggle()
            } label: {
                Text("Button: \(isStartingState ? "✅" : "❌")")
                    .font(.title)
                    .bold()
                    .foregroundStyle(.white)
                    .padding()
                    .padding(.horizontal, 16)
                    .background(isStartingState ? .red : .blue)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
            }

            Text(isStartingState ? "Starting..." : "Ending...")
                .font(.largeTitle)
                .bold()

            RoundedRectangle(cornerRadius: isStartingState ? 24 : 100)
                .fill(isStartingState ? .blue : .red)
                .frame(
                    width: isStartingState ? 300 : 200,
                    height: isStartingState ? 300 : 200
                )

            Spacer()
        }
    }
}

#Preview {
    TernaryBootcampView()
}
