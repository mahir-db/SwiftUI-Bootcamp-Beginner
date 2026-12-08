//
//  IntroView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 8/12/2026.
//

import SwiftUI

struct IntroView: View {

    @AppStorage("signed_in") private var isSignedIn: Bool = false

    var body: some View {
        ZStack {
            RadialGradient(
                colors: [
                    Color(red: 0.1764705926, green: 0, blue: 0.5607843399),
                    Color(red: 0.09019608051, green: 0, blue: 0.3019607961),
                ],
                center: .topLeading,
                startRadius: 4,
                endRadius: 500
            ).ignoresSafeArea()

            ZStack {
                if isSignedIn {
                    ProfileView()
                        .id("profile")
                        .transition(
                            .asymmetric(
                                insertion: .move(edge: .trailing),
                                removal: .move(edge: .leading)
                            )
                        )
                } else {
                    OnboardingView()
                        .id("onboarding")
                        .transition(
                            .asymmetric(
                                insertion: .move(edge: .trailing),
                                removal: .move(edge: .leading)
                            )
                        )
                }
            }
            .animation(
                .spring(response: 0.45, dampingFraction: 0.85),
                value: isSignedIn
            )
        }
    }
}

#Preview {
    IntroView()
}
