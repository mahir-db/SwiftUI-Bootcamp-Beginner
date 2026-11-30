//
//  EnvironmentObjectBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 30/11/2026.
//

import SwiftUI

@Observable
class EnvironmentViewModel {

    var devices: [String] = []

    init() {
        getData()
    }

    func getData() {
        self.devices.append(contentsOf: [
            "iPhone", "iPad", "iMac", "Apple Watch", "Apple TV", "MacBook",
            "AirPods", "Apple Vision", "AirTag",
        ])
    }
}

struct EnvironmentObjectBootcampView: View {

    @State private var viewModel = EnvironmentViewModel()

    var body: some View {
        NavigationStack {
            List {
                ForEach(viewModel.devices, id: \.self) { item in
                    NavigationLink(item) {
                        DetailsView(selectedItem: item)
                    }
                }
            }
            .navigationTitle("Apple Devices")
        }
        .environment(viewModel)  // inject here, once
    }
}

struct DetailsView: View {

    var selectedItem: String

    var body: some View {
        ZStack {
            // background
            Color.orange.ignoresSafeArea()
            // foreground
            NavigationLink {
                FinalView()
            } label: {
                Text(selectedItem)
                    .font(.headline)
                    .foregroundStyle(.orange)
                    .padding()
                    .padding(.horizontal)
                    .background(Color.white)
                    .clipShape(.rect(cornerRadius: 32))
            }

        }
        .navigationTitle("Details")
    }
}

struct FinalView: View {

    //@EnvironmentObject var viewModel: EnvironmentViewModel
    @Environment(EnvironmentViewModel.self) private var viewModel

    var body: some View {
        ZStack {
            // background
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(red: 0.1764705926, green: 0, blue: 0.5607843399),
                    Color(red: 0.09019608051, green: 0, blue: 0.3019607961),
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            ).ignoresSafeArea()

            // foreground
            ScrollView {
                VStack(spacing: 20) {
                    ForEach(viewModel.devices, id: \.self) { item2 in
                        Text(item2)
                    }
                }
                .foregroundColor(.white)
                .font(.largeTitle)
            }
        }
    }
}

#Preview {
    EnvironmentObjectBootcampView()
}
