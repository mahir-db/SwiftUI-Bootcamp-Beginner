//
//  ProfileView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 8/12/2026.
//

import SwiftUI

struct ProfileView: View {

    // app storage
    @AppStorage("name") var name: String?
    @AppStorage("age") var age: String?
    @AppStorage("gender") var gender: String?
    @AppStorage("signed_in") var isSignedIn: Bool = false

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 20)
                .fill(Color(.systemBackground))
                .frame(height: 400)
                .cornerRadius(20)
                .padding(.horizontal, 24)
                .shadow(
                    color: Color.black.opacity(0.2),
                    radius: 10,
                    x: 0,
                    y: 10
                )
            VStack {
                Image(systemName: "person.circle.fill")
                    .font(.system(size: 100))
                    .foregroundColor(.blue)
                    .padding(.bottom, 16)
                Text("\(name ?? "Unknown")")
                    .font(.title.bold())
                    .foregroundStyle(.primary)
                    .padding(.bottom, 8)
                if gender == "Male" {
                    Text("He is \(age ?? "0") years old")
                } else if gender == "Female" {
                    Text("She is \(age ?? "0") years old")
                } else {
                    Text("0 years old")
                }
                Button {
                    signOut()
                } label: {
                    HStack {
                        Image(systemName: "figure.walk")
                        Text("Sign Out")
                    }
                    .foregroundColor(.red)
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(8)
                    .padding(.top, 32)
                    .padding(.bottom, 16)
                    .shadow(
                        color: Color.black.opacity(0.1),
                        radius: 10,
                        x: 0,
                        y: 10
                    )
                    //.onTapGesture {
                    //    signOut()
                    //}
                    //.simultaneousGesture(
                    //    TapGesture().onEnded {
                    //        signOut()
                    //    }
                    //)
                }
            }
        }
        .frame(
            maxWidth: .infinity,
            alignment: .init(horizontal: .center, vertical: .top)
        )
    }

    private func signOut() {
        name = nil
        age = nil
        gender = nil
        withAnimation(.spring()) {
            isSignedIn = false
        }
    }
}

#Preview {
    ProfileView()
}
