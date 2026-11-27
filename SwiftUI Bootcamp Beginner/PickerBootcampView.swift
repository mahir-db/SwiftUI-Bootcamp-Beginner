//
//  PickerBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 26/11/2026.
//

import SwiftUI

struct PickerBootcampView: View {

    @State private var ageSelection: String = "20"
    @State private var flavorSelection: String = "Flavor.chocolate"
    @State private var filterSelection: String = "Most Recent"
    private let filterOptions: [String] = [
        "Most Recent", "Most Popular", "Most Liked",
    ]

    init() {
        UISegmentedControl.appearance().selectedSegmentTintColor = .white
        UISegmentedControl.appearance().backgroundColor = .gray

        UISegmentedControl.appearance().setTitleTextAttributes(
            [.foregroundColor: UIColor.white],
            for: .normal
        )
        UISegmentedControl.appearance().setTitleTextAttributes(
            [.foregroundColor: UIColor.custom],
            for: .selected
        )
    }

    var body: some View {
        NavigationStack {
            List {
                Section {
                    HStack {
                        Text("Your Age")
                            .font(.headline)

                        Spacer()

                        Text(ageSelection)
                            .font(.title3.bold())
                            .foregroundStyle(.blue)
                    }

                    Picker(selection: $ageSelection) {
                        ForEach(18..<100, id: \.self) { number in
                            Text("\(number)")
                                .tag("\(number)")
                        }
                    } label: {
                        Text("Pick Your Age")
                            .foregroundStyle(.custom)
                            .font(.headline)
                            .bold()
                    }
                    .pickerStyle(.wheel)
                    .frame(height: 150)
                    .listRowInsets(EdgeInsets())
                } header: {
                    Text("Age Selection")
                }

                Section {
                    Picker(selection: $flavorSelection) {
                        Text("Chocolate").tag("Flavor.chocolate")
                        Text("Vanilla").tag("Flavor.vanilla")
                        Text("Strawberry").tag("Flavor.strawberry")
                    } label: {
                        Text("Flavor")
                        Text("Choose your favorite flavor")
                    }
                } header: {
                    Text("Choose your favorite flavor.")
                }

                Section {
                    Picker(
                        selection: $filterSelection,
                        label: Text("Picker")
                    ) {
                        ForEach(filterOptions.indices, id: \.self) { index in
                            Text(filterOptions[index])
                                .tag(filterOptions[index])
                        }
                    }
                    .pickerStyle(.segmented)
                } header: {
                    Text("Filter Options")
                }

                Section {
                    Picker("Sort By", selection: $filterSelection) {
                        ForEach(filterOptions, id: \.self) { option in
                            Label(option, systemImage: "heart.fill")
                                .tag(option)
                        }
                    }
                    .pickerStyle(.menu)
                } header: {
                    Text("More Options")
                }

            }
            .navigationTitle("Picker Bootcamp")
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

#Preview {
    PickerBootcampView()
}
