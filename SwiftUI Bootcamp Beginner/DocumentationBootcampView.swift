//
//  DocumentationBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 28/11/2026.
//

import SwiftUI

struct DocumentationBootcampView: View {

    // MARK: Proprieties
    @State private var data: [String] = [
        "Apples", "Oranges", "Bananas",
    ]
    @State private var showAlert: Bool = false

    // MARK: Body

    // Mahir Debeche - Working copy - things to do:
    /*
     1) Fix title
     2) Fix alert
     */

    var body: some View {
        NavigationStack {
            ZStack {
                Color.green.ignoresSafeArea()
                foregroundLayer
            }
            .navigationTitle("Documentation")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showAlert.toggle()
                    } label: {
                        Image(systemName: "info.circle")
                    }
                    .alert(
                        "Alert Title",
                        isPresented: $showAlert
                    ) {
                        Text("OK")
                    } message: {
                        Text("This is the Alert Content!")
                    }

                }
            }
        }
    }

    // MARK: VIEWS

    /// This is the foreground layer that holds a scrollView.
    private var foregroundLayer: some View {
        ScrollView {
            Text("Hello, World!")
            ForEach(data, id: \.self) { name in
                Text(name)
                    .font(.headline)
            }
        }
    }

    // MARK: FUNCTIONS

    /// Gets an alert with a specified title.
    ///
    /// This function creates and returns an alert immediately. The alert will have a title based on the text parameter but it will NOT have a message.
    /// ```
    /// getAlert(text: "Hi") -> Alert(title: Text("Hi"))
    /// ```
    ///
    /// - Warning: There is no additional message in this Alert.
    /// - Parameter text: This is the title for the alert.
    /// - Returns: Returns an alert with a title.
    func getAlert(text: String) -> Alert {
        return Alert(title: Text(text))
    }
}

// MARK: Preview

#Preview {
    DocumentationBootcampView()
}
