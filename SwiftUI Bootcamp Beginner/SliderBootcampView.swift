//
//  SliderBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 28/11/2026.
//

import SwiftUI

struct SliderBootcampView: View {

    @State private var sliderValue1: Double = 4
    @State private var sliderValue2: Double = 3
    @State private var sliderValue3: Double = 2
    @State private var sliderValue4: Double = 1
    @State private var color: Color = .red

    var body: some View {
        NavigationView {
            List {
                Section {
                    Text("Rating: \(String(format: "%.0f", sliderValue1))")
                        .bold()
                        .foregroundColor(color)
                    Slider(value: $sliderValue1)
                } header: {
                    Text("Basic Slider")
                }

                Section {
                    Text("Rating: \(String(format: "%.0f", sliderValue2))")
                        .bold()
                        .foregroundColor(color)
                    Slider(value: $sliderValue2, in: 1...5)
                } header: {
                    Text("Slider with range")
                }

                Section {
                    Text("Rating: \(String(format: "%.0f", sliderValue3))")
                        .bold()
                        .foregroundColor(color)
                    Slider(value: $sliderValue3, in: 1...5, step: 1.0)
                } header: {
                    Text("Slider with range and step")
                }

                Section {
                    Text("Rating: \(String(format: "%.0f", sliderValue4))")
                        .bold()
                        .foregroundColor(color)
                    Slider(
                        value: $sliderValue4,
                        in: 1...5,
                        step: 1.0,
                        onEditingChanged: { (_) in
                            color = .blue
                        },
                        minimumValueLabel:
                            Text("1")
                            .font(.title)
                            .bold()
                            .foregroundColor(.orange),
                        maximumValueLabel:
                            Text("5")
                            .font(.title)
                            .bold()
                            .foregroundColor(.yellow),
                        label: {
                            Text("Rating")
                        }
                    )
                    .tint(.red)
                } header: {
                    Text(
                        "slider with range, step, editing changed, min max values label and label"
                    )
                }
            }
            .navigationTitle("Slider Bootcamp")
        }
    }
}

#Preview {
    SliderBootcampView()
}
