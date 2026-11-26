//
//  TextFieldBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 26/11/2026.
//

import SwiftUI

struct TextFieldBootcampView: View {

    @State private var textFieldName: String = ""
    @State private var namesArray: [String] = []

    var body: some View {
        ZStack {
            NavigationView {
                ScrollView {
                    VStack {
                        TextField("Type your name ...", text: $textFieldName)
                            .padding()
                            .background(Color.gray.opacity(0.3))
                            .cornerRadius(16)
                            .foregroundStyle(.black)
                            .padding(.top, 16)
                        Button {
                            if isValidField() {
                                saveName()
                            }
                        } label: {
                            Text("Add New Name")
                                .frame(maxWidth: .infinity)
                                .font(.title3)
                                .padding()
                                .bold()
                                .background(
                                    isValidField()
                                        ? Color.blue : Color.gray.opacity(0.7)
                                )
                                .foregroundStyle(.white)
                                .cornerRadius(16)
                                .padding(.bottom, 16)
                        }

                        ForEach(namesArray, id: \.self) { name in
                            HStack {
                                Circle()
                                    .fill(.custom)
                                    .frame(width: 32, height: 32)
                                    .overlay {
                                        Text(name.first?.uppercased() ?? "")
                                            .foregroundStyle(.white)
                                            .font(.headline)
                                            .bold()
                                    }
                                Text(name)
                                Spacer()
                                Image(systemName: "chevron.forward")
                            }
                            Divider()
                        }
                        Spacer()
                    }
                }
                .navigationTitle("Text Field Bootcamp")
                .padding(.horizontal, 16)
            }
        }
    }

    private func isValidField() -> Bool {
        if textFieldName.trimmingCharacters(in: .whitespacesAndNewlines).count
            >= 3
        {
            true
        } else {
            false
        }
    }

    private func saveName() {
        namesArray.append(textFieldName)
        textFieldName = ""
    }
}

#Preview {
    TextFieldBootcampView()
}
