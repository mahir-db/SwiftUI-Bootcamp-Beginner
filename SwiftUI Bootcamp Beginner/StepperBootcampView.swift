//
//  StepperBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 28/11/2026.
//

import SwiftUI

struct StepperBootcampView: View {

    @State private var stepperValue: Int = 10
    @State private var widthIncrement: CGFloat = 0
    var body: some View {
        NavigationView {
            List {
                Section {
                    Stepper("Stepper: \(stepperValue)", value: $stepperValue)
                } header: {
                    Text("Basic Stepper")
                }

                Section {
                    RoundedRectangle(cornerRadius: 25.0)
                        .frame(
                            width: 100 + widthIncrement,
                            height: 100,
                            alignment: .center
                        )
                        .padding(.vertical, 24)

                    Stepper(
                        "Rounded Rectangle Width \(Int(widthIncrement + 100))"
                    ) {
                        // increment
                        incrementWidth(by: 100)
                    } onDecrement: {
                        // decrement
                        incrementWidth(by: -100)
                    }
                    .contentTransition(.numericText())
                    .animation(.easeInOut(duration: 0.2), value: widthIncrement)
                } header: {
                    Text("Stepper Rounded Rectangle")
                }
            }
            .navigationTitle("Stepper Bootcamp")
        }
    }

    private func incrementWidth(by amount: CGFloat) {
        withAnimation(.easeInOut) {
            widthIncrement += amount
        }
    }
}

#Preview {
    StepperBootcampView()
}
