//
//  ContextMenuBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 26/11/2026.
//

import SwiftUI

struct ContextMenuBootcampView: View {

    @State private var cardBackgroundColor: Color = Color(
        red: 0.1764705926,
        green: 0.01176470611,
        blue: 0.5607843399
    )
    var body: some View {
        ZStack {
            VStack(alignment: .leading) {
                HStack {
                    Image(systemName: "house.fill")
                        .font(.title3)
                    Text("Context Menu")
                        .font(.title)
                        .bold()
                }
                .padding(.bottom, 4)
                Text("SwiftUI Bootcamp Beginner")
                    .font(.title3)
                    .bold()
                    .padding(.bottom, 4)
                Text(
                    "Here’s a simple guide on how to use the context menu. To access it, simply make a long press on the card."
                )

            }
            .padding(24)
            .foregroundStyle(.white)
            .background(cardBackgroundColor)
            .clipShape(RoundedRectangle(cornerRadius: 24))
            .shadow(radius: 4)
            .contextMenu {
                Button {
                    cardBackgroundColor = .yellow
                } label: {
                    Label("Share post", systemImage: "flame.fill")
                }

                Button {
                    cardBackgroundColor = .red
                } label: {
                    HStack {
                        Text("Report post")
                        Image(systemName: "exclamationmark.bubble.fill")
                    }
                }

                Button {
                    cardBackgroundColor = .green
                } label: {
                    HStack {
                        Text("Like post")
                        Image(systemName: "heart.fill")
                    }
                }

                Button {
                    cardBackgroundColor = .custom
                } label: {
                    HStack {
                        Text("Cancel")
                        Image(systemName: "xmark.circle.fill")
                    }
                }
            }
        }
    }
}

#Preview {
    ContextMenuBootcampView()
}
