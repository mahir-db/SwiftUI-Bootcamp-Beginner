//
//  ListSwipeActionsBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 8/12/2026.
//

import SwiftUI

struct ListSwipeActionsBootcampView: View {

    @State var fruits: [String] = [
        "apple", "orange", "banana", "peach",
    ]

    var body: some View {
        List {
            ForEach(fruits, id: \.self) {
                Text($0.capitalized)
                    .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                        Button("Archive") {

                        }
                        .tint(.green)
                        Button("Save") {

                        }
                        .tint(.blue)
                        Button("Junk") {

                        }
                        .tint(.black)
                    }
                    .swipeActions(edge: .leading, allowsFullSwipe: false) {
                        Button("Share") {

                        }
                        .tint(.yellow)
                    }
            }
            //.onDelete(perform: delete)
        }
    }

    private func delete(indexSet: IndexSet) {

    }
}

#Preview {
    ListSwipeActionsBootcampView()
}
