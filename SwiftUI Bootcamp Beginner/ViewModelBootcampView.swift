//
//  ViewModelBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 28/11/2026.
//

import SwiftUI

struct Fruit: Identifiable {
    let id = UUID()
    let name: String
}

@Observable
class FruitViewModel {

    var fruits: [Fruit] = []
    var isLoading: Bool = false

    init() {
        getFruits()
    }

    func getFruits() {
        let fruits: [Fruit] = [
            Fruit(name: "Apple"),
            Fruit(name: "Banana"),
            Fruit(name: "Orange"),
            Fruit(name: "Pineapple"),
            Fruit(name: "Strawberry"),
            Fruit(name: "Kiwi"),
        ]

        self.isLoading = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) { [weak self] in
            self?.fruits = fruits
            self?.isLoading = false
        }
    }

    func deleteFruit(_ fruitIndex: IndexSet) {
        fruits.remove(atOffsets: fruitIndex)
    }
}

struct ViewModelBootcampView: View {

    // @StateObject -> USE THIS ON CREATION / INIT
    // @ObservedObject -> USE THIS FOR SUBVIEWS
    //@ObservedObject var fruitViewModel: FruitViewModel = FruitViewModel()
    @State var fruitViewModel: FruitViewModel = FruitViewModel()

    var body: some View {
        NavigationStack {
            List {
                ForEach(fruitViewModel.fruits) { fruit in
                    NavigationLink {
                        DetailsFruit(fruit: fruit)
                    } label: {
                        Text(fruit.name)
                    }
                }
                .onDelete(perform: fruitViewModel.deleteFruit)
            }
            .navigationTitle("Fruits List")
        }
    }
}

struct DetailsFruit: View {

    var fruit: Fruit

    var body: some View {
        ZStack {
            Color.green.ignoresSafeArea()

            Text(fruit.name)
                .font(.largeTitle)
                .bold()
                .padding(40)
                .background(Color.white)
                .clipShape(.rect(cornerRadius: 12))
        }
        .navigationTitle(fruit.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    ViewModelBootcampView()
}
