//
//  SubmitTextFieldBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 8/12/2026.
//

import SwiftUI

struct SubmitTextFieldBootcampView: View {

    @State private var text: String = ""

    var body: some View {
        VStack {
            TextField("Placeholder...", text: $text)
                .submitLabel(.route)
                .onSubmit {
                    print("Something to the console!")
                }
            
            TextField("Placeholder...", text: $text)
                .submitLabel(.next)
                .onSubmit {
                    print("Something to the console!")
                }

            TextField("Placeholder...", text: $text)
                .submitLabel(.search)
                .onSubmit {
                    print("Something to the console!")
                }
        }
        .padding()
    }
}

#Preview {
    SubmitTextFieldBootcampView()
}
