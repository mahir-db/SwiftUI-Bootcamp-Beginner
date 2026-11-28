//
//  DatePickerBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 27/11/2026.
//

import SwiftUI

struct DatePickerBootcampView: View {

    @State private var selectedDate: Date = Date()
    private let startingDate: Date =
        Calendar.current.date(from: DateComponents(year: 2020)) ?? Date()
    private let endingDate: Date = Date()
    var dateFormatter: DateFormatter {
        let formatter = DateFormatter()
        formatter.dateStyle = .short
        formatter.timeStyle = .short
        return formatter
    }

    var body: some View {
        NavigationStack {
            List {
                Section {
                    HStack {
                        Text("Date:")
                            .font(.headline)

                        Spacer()

                        Text(dateFormatter.string(from: selectedDate))
                            .font(.title3.bold())
                            .foregroundStyle(.blue)
                    }
                } header: {
                    Text("Selected Date")
                }
                Section {
                    DatePicker("select a date", selection: $selectedDate)
                        .datePickerStyle(.graphical)
                } header: {
                    Text("Graphical Date Picker")
                }

                Section {
                    DatePicker("select a date", selection: $selectedDate)
                        //.datePickerStyle(.graphical)
                        .datePickerStyle(.wheel)
                } header: {
                    Text("Wheel Date Picker")
                }

                Section {
                    DatePicker(
                        "Select a Date",
                        selection: $selectedDate,
                        displayedComponents: [.date, .hourAndMinute]
                    )
                } header: {
                    Text("Select Date Display Components")
                }

                Section {
                    DatePicker(
                        "Select a Date",
                        selection: $selectedDate,
                        in: startingDate...endingDate,
                        displayedComponents: [.date]
                    )
                    .tint(.red)
                    .datePickerStyle(.compact)
                } header: {
                    Text("Select Date from a Range")
                }
            }
            .navigationTitle("Date Picker Bootcamp")
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

#Preview {
    DatePickerBootcampView()
}
