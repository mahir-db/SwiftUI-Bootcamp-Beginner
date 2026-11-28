//
//  IfLetGuardBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 28/11/2026.
//

import SwiftUI

struct IfLetGuardBootcampView: View {

    @State private var currentUserID: String? = nil
    @State private var displayText: String?
    @State private var displayText2: String?
    @State private var isLoading: Bool = true

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack {
                    Text("Here we are practicing safe coding!")
                        .font(.title3)
                    Text("Here coding!")

                    if let text = displayText {
                        Text(text)
                            .font(.title)
                            .padding()
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }
                    
                    if let text = displayText2 {
                        Text(text)
                            .font(.title)
                            .padding()
                            .frame(maxWidth: .infinity, alignment: .init(horizontal: .leading, vertical: .top))
                    }

                    if isLoading {
                        ProgressView()
                    }
                }
            }
            .navigationTitle("Safe Coding If Let Guard")
            .onAppear {
                loadingData()
                loadingData2()
            }
        }
    }

    private func loadingData() {
        if let userID = currentUserID {
            DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                self.displayText = "Hello \(userID)"
                self.isLoading = false
            }
        } else {
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                self.displayText = "Error loading user ID"
                self.isLoading = false
            }
        }
    }

    private func loadingData2() {
        guard let userID = currentUserID else {
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                displayText2 = "Error loading user ID"
                self.isLoading = false
            }
            return
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
            self.displayText = "Hello \(userID)"
            self.isLoading = false
        }
    }
}

#Preview {
    IfLetGuardBootcampView()
}
