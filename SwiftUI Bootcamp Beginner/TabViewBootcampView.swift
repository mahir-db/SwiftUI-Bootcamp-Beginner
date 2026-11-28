//
//  TabViewBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 28/11/2026.
//

import SwiftUI

struct TabViewBootcampView: View {

    enum AppTab: Hashable {
        case home, favorite, contact, settings
    }

    @State private var selectedTab: AppTab = .home

    var body: some View {
        TabView(selection: $selectedTab) {
            Tab("Home", systemImage: "house", value: .home) {
                HomeView(selectedTab: $selectedTab)
                //Text("HOME TABS")
            }
            Tab("Favorite", systemImage: "heart", value: .favorite) {
                Text("FAVORITE TABS")
            }
            Tab("Contact", systemImage: "person.crop.circle", value: .contact) {
                Text("CONTACT TABS")
            }
            Tab("Settings", systemImage: "gearshape", value: .settings) {
                Text("SETTINGS TABS")
            }
        }
    }
}

struct HomeView: View {

    @Binding var selectedTab: TabViewBootcampView.AppTab
    private let icons: [String] = [
        "heart.fill", "globe", "house.fill", "person.fill",
    ]

    var body: some View {
        ZStack {
            Color.gray.ignoresSafeArea()
            NavigationView {
                VStack {
                    TabView {
                        ForEach(icons, id: \.self) { icon in
                            Image(systemName: icon)
                                .resizable()
                                .scaledToFit()
                                .padding(48)
                        }
                    }
                    .background(
                        RadialGradient(
                            gradient: Gradient(colors: [Color.red, Color.blue]),
                            center: .center,
                            startRadius: 5,
                            endRadius: 300
                        )
                    )
                    .frame(height: 300)
                    .tabViewStyle(.page)
                }
                .navigationTitle(Text("Home Page"))
                .toolbar(content: {
                    ToolbarItem(placement: .topBarLeading) {
                        Button {
                            selectedTab = .favorite
                        } label: {
                            Image(systemName: "heart.fill")
                        }
                    }

                    ToolbarItem(placement: .topBarTrailing) {
                        HStack {
                            Button {
                                selectedTab = .contact
                            } label: {
                                Image(systemName: "person.crop.circle")
                            }

                            Button {
                                selectedTab = .settings
                            } label: {
                                Image(systemName: "gearshape")
                            }
                        }
                        .padding(.horizontal, 4)
                    }
                })
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(Color.red.opacity(0.2))
            }
        }
    }
}

#Preview {
    TabViewBootcampView()
}
