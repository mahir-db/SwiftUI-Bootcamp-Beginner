//
//  AppStorageBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 30/11/2026.
//

import SwiftUI

struct AppStorageBootcampView: View {

    @AppStorage("name") private var currentUserName: String?

    var body: some View {
        ZStack {
            Color.yellow.ignoresSafeArea()

            VStack(spacing: 20) {
                Text(currentUserName ?? "Add Name Here")

                if let name = currentUserName {
                    Text(name)
                }

                Button {
                    let name: String = "Mohamed"
                    currentUserName = name
                    //UserDefaults.standard.set(name, forKey: "username")
                } label: {
                    Text("Save".uppercased())
                        .font(.title2)
                        .bold()
                        .padding(12)
                        .padding(.horizontal, 16)
                        .foregroundStyle(.white)
                        .background(.blue)
                        .clipShape(.rect(cornerRadius: 24))
                }
                //.onAppear() {
                //    currentUserName = UserDefaults.standard.string(forKey: "username")
                //}

            }
        }
        .navigationTitle("App Storage")
    }
}

#Preview {
    AppStorageBootcampView()
}
