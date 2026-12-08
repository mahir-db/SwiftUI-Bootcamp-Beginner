//
//  AsyncImageBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 8/12/2026.
//

import SwiftUI

struct AsyncImageBootcampView: View {

    private let url = URL(string: "https://picsum.photos/300")

    var body: some View {
        VStack {
            AsyncImage(url: url) { returnedImage in
                returnedImage
                    .resizable()
                    .scaledToFit()
                    .frame(width: 150, height: 150)
                    .clipShape(RoundedRectangle(cornerRadius: 24))
            } placeholder: {
                ProgressView()
            }

            AsyncImage(url: url) { phase in
                switch phase {
                case .empty:
                    ProgressView()
                case .success(let image):
                    image
                        .resizable()
                        .scaledToFit()
                        .frame(width: 150, height: 150)
                        .cornerRadius(24)
                case .failure:
                    Image(systemName: "questionmark")
                        .font(.headline)
                default:
                    EmptyView()
                }
            }
        }
    }
}

#Preview {
    AsyncImageBootcampView()
}
