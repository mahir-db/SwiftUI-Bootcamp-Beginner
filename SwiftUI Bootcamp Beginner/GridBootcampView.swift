//
//  GridBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 21/11/2026.
//

import SwiftUI

struct GridBootcampView: View {

    let columns: [GridItem] = [
        GridItem(.flexible(), spacing: 16, alignment: .center),
        GridItem(.flexible(), spacing: 16, alignment: .center),
    ]

    var body: some View {
        ScrollView {
            RoundedRectangle(cornerRadius: 24)
                .fill(.custom)
                .frame(height: 200)
                .padding(.horizontal, 16)
                .overlay(alignment: .center) {
                    Text("Lazy Grid")
                        .foregroundStyle(.white)
                        .font(.largeTitle.bold())
                }

            LazyVGrid(
                columns: columns,
                alignment: .center,
                spacing: 16,
                pinnedViews: [.sectionHeaders]
            ) {
                Section {
                    ForEach(0..<10, id: \.self) { index in
                        VStack {
                            Image("the-rock")
                                .resizable()
                                .scaledToFill()
                                .frame(width: 100, height: 100)
                                .clipShape(Circle())
                            Text("The Rock")
                                .font(.title2.bold())
                                .foregroundStyle(.white)
                            Text("Actor")
                                .foregroundStyle(.white)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(16)
                        .background(.blue)
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                    }
                } header: {
                    Text("Favorites")
                        .font(.title.bold())
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
            }
            .padding(.horizontal, 16)

            LazyVGrid(
                columns: columns,
                alignment: .center,
                spacing: 16,
                pinnedViews: [.sectionHeaders]
            ) {
                Section {
                    ForEach(0..<10, id: \.self) { index in
                        VStack {
                            Image("the-rock")
                                .resizable()
                                .scaledToFill()
                                .frame(width: 100, height: 100)
                                .clipShape(Circle())
                            Text("The Rock")
                                .font(.title2.bold())
                                .foregroundStyle(.white)
                            Text("Old Actor")
                                .foregroundStyle(.white)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(16)
                        .background(.blue)
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                    }
                } header: {
                    Text("Recent Added")
                        .font(.title.bold())
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
            }
            .padding(.horizontal, 16)
        }
    }
}

#Preview {
    GridBootcampView()
}
