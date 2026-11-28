//
//  ModelBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 28/11/2026.
//

import SwiftUI

struct User: Identifiable {
    let id: String = UUID().uuidString
    let name: String
    let username: String
    let followers: Int
    let following: Int
    let isVerified: Bool
    let profileColor: Color
}

struct ModelBootcampView: View {

    @State private var users: [User] = [
        User(
            name: "Mohamed",
            username: "mohamed.032913",
            followers: 18,
            following: 633,
            isVerified: false,
            profileColor: Color.blue.opacity(0.7)
        ),
        User(
            name: "Amine",
            username: "dz_amine_03",
            followers: 328,
            following: 633,
            isVerified: true,
            profileColor: Color.red.opacity(0.7)
        ),
        User(
            name: "Djamel",
            username: "djamel_djamel",
            followers: 892,
            following: 633,
            isVerified: false,
            profileColor: Color.yellow.opacity(0.7)
        ),
        User(
            name: "Nacer",
            username: "nacer_dziri",
            followers: 128,
            following: 633,
            isVerified: true,
            profileColor: Color.green.opacity(0.7)
        ),
        User(
            name: "Abdelkader",
            username: "abdelkader_03",
            followers: 87,
            following: 633,
            isVerified: true,
            profileColor: Color.purple.opacity(0.7)
        ),
    ]

    var body: some View {
        NavigationView {
            List {
                Section {
                    ForEach(users) { user in
                        HStack(spacing: 15.0) {
                            Circle()
                                .fill(user.profileColor)
                                .frame(width: 48, height: 48)
                                .overlay {
                                    Text(
                                        user.name.uppercased().first!
                                            .description
                                    )
                                    .font(.title2.bold())
                                }

                            VStack(alignment: .leading) {
                                HStack(spacing: 4) {
                                    Text(user.name)
                                        .font(.headline)
                                    if user.isVerified {
                                        Image(systemName: "checkmark.seal.fill")
                                            .foregroundStyle(.blue)
                                            .frame(width: 24, height: 24)
                                    }
                                }
                                Text("@" + user.username)
                                    .foregroundColor(.gray)
                                    .font(.caption)
                            }

                            Spacer()

                            VStack(alignment: .center) {
                                Text("\(user.followers)")
                                    .font(.headline.bold())
                                Text("Followers")
                                    .foregroundColor(.gray)
                                    .font(.caption)
                            }
                        }
                    }
                } header: {
                    Text("Users List")
                } footer: {
                    Text("This is a list of all users in the database.")
                }

                Section {
                    HStack {
                        Text("All Users")
                        Spacer()
                        Text("\(users.count)")
                            .font(.headline)
                            .bold()
                    }
                    HStack {
                        Text("Verified Users")
                        Spacer()
                        Text("\(users.filter{$0.isVerified}.count)")
                            .font(.headline)
                            .bold()
                    }
                } header: {
                    Text("Users Count")
                }
            }
            .navigationTitle("Users")
        }
    }
}

#Preview {
    ModelBootcampView()
}
