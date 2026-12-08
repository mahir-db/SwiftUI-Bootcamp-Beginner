//
//  FocusStateBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 8/12/2026.
//

import SwiftUI

struct FocusStateBootcampView: View {

    enum OnboardingField: Hashable {
        case username
        case password
    }

    @FocusState var focusedField: OnboardingField?
    @State var username: String = ""
    @State var password: String = ""

    var body: some View {
        VStack {
            TextField("Type your username...", text: $username)
                .frame(
                    maxWidth: .infinity,
                    alignment: .init(horizontal: .leading, vertical: .center)
                )
                .focused($focusedField, equals: .username)
                .padding()
                .background(Color.gray.brightness(0.3))
                .clipShape(.capsule)

            SecureField("Type your password...", text: $password)
                .frame(
                    maxWidth: .infinity,
                    alignment: .init(horizontal: .leading, vertical: .center)
                )
                .focused($focusedField, equals: .password)
                .padding()
                .background(Color.gray.brightness(0.3))
                .clipShape(.capsule)
                .padding(.bottom, 16)

            Button {
                let isValidUsername: Bool = !username.isEmpty
                let isValidPassword: Bool = !password.isEmpty
                if isValidPassword && isValidUsername {

                } else if isValidUsername {
                    focusedField = .password
                } else {
                    focusedField = .username
                }
            } label: {
                Text("Sign In")
                    .font(Font.largeTitle.bold())
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 8)
            }
            .buttonStyle(.borderedProminent)
            .buttonBorderShape(.capsule)

        }
        .padding(24)
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
                focusedField = .password
            }
        }
    }
}

#Preview {
    FocusStateBootcampView()
}
