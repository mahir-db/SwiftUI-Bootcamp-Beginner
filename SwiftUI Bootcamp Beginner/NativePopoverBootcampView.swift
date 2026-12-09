//
//  NativePopoverBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 9/12/2026.
//

import SwiftUI

struct NativePopoverBootcampView: View {

    @State private var showPopover: Bool = false
    @State var feedbackOptions: [String] = [
        "Very good 🥳", "Average 🙂", "Very bad 😡",
    ]

    var body: some View {
        ZStack {
            Color.green.ignoresSafeArea()

            Button {
                showPopover.toggle()
            } label: {
                Text("Show Popover")
                    .padding(20)
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .clipShape(.capsule)
            }
            .popover(
                isPresented: $showPopover,
                attachmentAnchor: .point(.top)
            ) {
                ScrollView {
                    VStack {
                        ForEach(feedbackOptions, id: \.self) { option in
                            Button {

                            } label: {
                                Text(option)
                                    .font(.headline)
                                    .foregroundStyle(.black)
                            }
                            if feedbackOptions.last != option {
                                Divider()
                            }
                        }
                    }
                }
                .padding(20)
                .presentationCompactAdaptation(.popover)
            }
        }
    }
}

#Preview {
    NativePopoverBootcampView()
}
