//
//  BackgroundAndOverlayBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 21/11/2026.
//

import SwiftUI

struct BackgroundAndOverlayBootcampView: View {
    var body: some View {
        Image(systemName: "heart.fill")
            .font(.system(size: 40))
            .foregroundStyle(.white)
            .background {
                Circle()
                    .fill(
                        LinearGradient(
                            gradient: Gradient(colors: [
                                Color(
                                    red: 0.5568627715,
                                    green: 0.3529411852,
                                    blue: 0.9686274529,
                                    opacity: 1
                                ),
                                Color(
                                    red: 0.3647058904,
                                    green: 0.06666667014,
                                    blue: 0.9686274529,
                                    opacity: 1
                                ),
                            ]),
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 100, height: 100)
                    .shadow(
                        color: Color(
                            red: 0.3647058904,
                            green: 0.06666667014,
                            blue: 0.9686274529,
                            opacity: 0.5
                        ),
                        radius: 10,
                        x: 0,
                        y: 10
                    )
                    .overlay(
                        Circle()
                            .fill(.blue)
                            .frame(width: 32, height: 32)
                            .overlay(
                                Text("5")
                                    .font(.headline)
                                    .foregroundStyle(.white)
                            )
                            .shadow(
                                color: Color(
                                    red: 0.3647058904,
                                    green: 0.06666667014,
                                    blue: 0.9686274529,
                                    opacity: 0.5
                                ),
                                radius: 10,
                                x: 5,
                                y: 5
                            ),
                        alignment: .bottomTrailing
                    )
            }
    }
}

#Preview {
    BackgroundAndOverlayBootcampView()
}
