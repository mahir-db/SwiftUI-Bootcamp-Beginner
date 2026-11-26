//
//  ToggleBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 26/11/2026.
//

import SwiftUI

struct ToggleBootcampView: View {

    @State var toggleIsOn: Bool = false

    var body: some View {
        VStack {
            HStack {
                Text("Toggle:")
                    .font(.title)
                    .bold()
                    .padding()

                Text(toggleIsOn ? "Online" : "Offline")
                    .font(.headline)
            }

            Toggle("Toggle", isOn: $toggleIsOn)
                .tint(.custom)
            Toggle(isOn: $toggleIsOn) {
                Text("Change Status")
            }
            .tint(.custom)

            Spacer()
        }
        .padding(.horizontal, 80)
    }
}

#Preview {
    ToggleBootcampView()
}
