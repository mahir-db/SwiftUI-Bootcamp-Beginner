//
//  ListBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 22/11/2026.
//

import SwiftUI

struct ListBootcampView: View {

    @State private var fruits: [String] = [
        "Apple", "Banana", "Orange", "Pineapple", "Strawberry",
    ]
    @State private var vegetables: [String] = [
        "Carrot", "Broccoli", "Cauliflower", "Lettuce", "Spinach",
    ]

    var body: some View {
        NavigationView {
            List {
                Section {
                    ForEach(Array(fruits.enumerated()), id: \.element) {
                        index,
                        fruit in
                        Text("\(index + 1). \(fruit)")
                            .foregroundStyle(.white)
                    }
                    .onDelete(perform: { indexSet in
                        deleteFruit(at: indexSet)
                    })
                    .onMove(perform: { indexSet, int in
                        moveFruit(fromOffsets: indexSet, toOffset: int)
                    })
                    .listRowBackground(Color.orange)
                } header: {
                    HStack {
                        Image(systemName: "flame.fill")
                        Text("Fruits")
                            .bold()
                    }
                } footer: {
                    Text("All the \(fruits.count) Fruits They Are Yummy!")
                        .font(.caption)
                }

                Section {
                    ForEach(Array(vegetables.enumerated()), id: \.element) {
                        index,
                        vegetable in
                        Text("\(index + 1). \(vegetable)")
                            .foregroundStyle(.white)
                    }
                    .onDelete(perform: { indexSet in
                        deleteVegetable(at: indexSet)
                    })
                    .onMove(perform: { indexSet, int in
                        moveVegetable(fromOffsets: indexSet, toOffset: int)
                    })
                    .listRowBackground(Color.green)
                } header: {
                    HStack {
                        Image(systemName: "carrot.fill")
                        Text("Vegetables")
                            .bold()
                    }
                } footer: {
                    Text(
                        "All the \(vegetables.count) Vegetables They Are Healthy!"
                    )
                    .font(.caption)
                }

            }
            .navigationTitle("Grocery List")
            //.navigationBarItems(leading: <#T##View#>, trailing: <#T##View#>)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    EditButton()
                }

                ToolbarItem(placement: .topBarTrailing) {
                    addButton
                }
            }
        }
    }

    var addButton: some View {
        Button {
            fruits.append("Watermelon")
        } label: {
            Image(systemName: "plus").symbolEffect(.bounce)
        }
    }

    func deleteFruit(at offset: IndexSet) {
        fruits.remove(atOffsets: offset)
    }

    func moveFruit(fromOffsets: IndexSet, toOffset: Int) {
        fruits.move(fromOffsets: fromOffsets, toOffset: toOffset)
    }

    func deleteVegetable(at offset: IndexSet) {
        vegetables.remove(atOffsets: offset)
    }

    func moveVegetable(fromOffsets: IndexSet, toOffset: Int) {
        vegetables.move(fromOffsets: fromOffsets, toOffset: toOffset)
    }

}

#Preview {
    ListBootcampView()
}
