//
//  ActionSheetBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 25/11/2026.
//

import SwiftUI

struct ActionSheetBootcampView: View {

    @State private var currentPost: ActionSheetOptions?
    @State private var currentPostOption: ActionSheetOptions?

    enum ActionSheetOptions {
        case isMyPost
        case isOthersPost
    }

    var body: some View {
        ZStack {
            VStack {
                Button {
                    currentPost = .isMyPost
                } label: {
                    Text("Show Action Sheet")
                        .font(.title3)
                        .foregroundStyle(.black)
                        .padding()
                        .padding(.horizontal, 16)
                        .background(Color.white)
                        .cornerRadius(16)
                        .shadow(radius: 7)
                }
                .confirmationDialog("Title", item: $currentPost) { a in
                    Button("Report", role: .destructive) {

                    }
                    Button("Share", role: .confirm) {

                    }
                    Button("Delete", role: .destructive) {

                    }
                    Button(role: .cancel) {

                    }
                } message: { a in
                    Text("Show Action Sheet")
                        .font(.title3)
                        .foregroundStyle(.black)
                        .padding()
                        .padding(.horizontal, 16)
                        .background(Color.white)
                        .cornerRadius(16)
                        .shadow(radius: 7)
                }
                Spacer()
                VStack {
                    HStack {
                        Circle()
                            .frame(width: 32, height: 32)
                        Text("The Name")
                        Spacer()
                        Button {
                            currentPostOption = .isOthersPost
                        } label: {
                            Image(systemName: "ellipsis")
                        }
                        .confirmationDialog(
                            "What would you like to do?",
                            item: $currentPostOption
                        ) { a in
                            Button("Report", role: .destructive) {

                            }
                            Button("Share", role: .confirm) {

                            }
                            Button("Delete", role: .destructive) {

                            }
                            Button(role: .cancel) {

                            }
                        } message: { a in
                            Text("This action cannot be undone.")
                        }
                    }
                    .padding(.horizontal, 16)
                }
                Spacer()

            }
        }
    }
}

#Preview {
    ActionSheetBootcampView()
}
