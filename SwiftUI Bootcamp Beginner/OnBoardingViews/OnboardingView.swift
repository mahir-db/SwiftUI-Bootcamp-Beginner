//
//  OnboardingView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 8/12/2026.
//

import SwiftUI

struct OnboardingView: View {

    // Onboarding states:
    /*
     0 - Welcome screen
     1 - Add name
     2 - Add age
     3 - Add gender
     */
    @State private var onboardingState: Int = 0
    @State private var isPressed: Bool = false
    @State private var isGoingBack: Bool = false
    private var transitionForward: AnyTransition = .asymmetric(
        insertion: .move(edge: .trailing),
        removal: .move(edge: .leading)
    )

    private var transitionBackward: AnyTransition = .asymmetric(
        insertion: .move(edge: .leading),
        removal: .move(edge: .trailing)
    )

    @State private var name: String = "John"
    @State private var age: Double = 25
    @State private var gender: String = "Male"

    // app storage
    @AppStorage("name") private var currentUserName: String?
    @AppStorage("age") private var currentUserAge: Int?
    @AppStorage("gender") private var currentUserGender: String?
    @AppStorage("signed_in") private var currentUserSignedIn: Bool = false

    var body: some View {
        ZStack {
            ZStack {
                switch onboardingState {
                case 0:
                    WelcomeView.transition(
                        isGoingBack ? transitionBackward : transitionForward
                    )
                case 1:
                    NameView.transition(
                        isGoingBack ? transitionBackward : transitionForward
                    )
                case 2:
                    AgeView.transition(
                        isGoingBack ? transitionBackward : transitionForward
                    )
                case 3:
                    GenderView.transition(
                        isGoingBack ? transitionBackward : transitionForward
                    )
                default: EmptyView()
                }
            }

            VStack {
                Spacer()
                bottomButton
            }
            .padding(24)
        }
    }
}

#Preview {
    OnboardingView()
        .background(
            RadialGradient(
                colors: [
                    Color(red: 0.1764705926, green: 0, blue: 0.5607843399),
                    Color(red: 0.09019608051, green: 0, blue: 0.3019607961),
                ],
                center: .topLeading,
                startRadius: 4,
                endRadius: 500
            )
        )
}

// MARK: COMPONENTS

extension OnboardingView {

    var bottomButton: some View {
        Text(
            onboardingState == 0
                ? "Get Started" : onboardingState == 3 ? "Done" : "Continue"
        )
        //.foregroundStyle(isPressed ? .blue.opacity(0.7) : .blue)
        .foregroundStyle(.blue)
        .font(.headline.bold())
        .frame(height: 56)
        .frame(maxWidth: .infinity)
        .background(isPressed ? Color.white.opacity(0.88) : Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .scaleEffect(isPressed ? 0.97 : 1.0)
        .shadow(
            color: .black.opacity(isPressed ? 0.1 : 0.25),
            radius: isPressed ? 2 : 6,
            y: isPressed ? 1 : 4
        )
        .animation(.easeInOut(duration: 0.12), value: isPressed)
        .gesture(
            DragGesture(minimumDistance: 0)
                .onChanged { _ in
                    isPressed = true
                }
                .onEnded { _ in
                    isPressed = false
                    handleNextButtonPressed()
                }
        )
    }

    var OnboardingTopBarView: some View {
        HStack {
            Button {
                isGoingBack = true
                withAnimation(.spring()) {
                    onboardingState -= 1
                }
            } label: {
                Circle()
                    .foregroundStyle(.white)
                    .frame(width: 48, height: 48)
                    .overlay {
                        Image(systemName: "chevron.left")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 24, height: 24)
                            .foregroundStyle(.black)
                    }
            }
            Spacer()
        }
        .padding(.horizontal, 24)
    }

    var WelcomeView: some View {
        VStack(spacing: 40) {
            Spacer()
            Image(systemName: "heart.text.square.fill")
                .resizable()
                .foregroundStyle(.white)
                .scaledToFit()
                .frame(width: 200, height: 200)

            Text("Find your match.")
                .foregroundStyle(.white)
                .font(Font.largeTitle.bold())
                .overlay(
                    Capsule(style: .continuous)
                        .frame(height: 3)
                        .offset(y: 5)
                        .foregroundColor(.white),
                    alignment: .bottom
                )
            Text(
                "This is the #1 app for finding your match online! In this tutorial we are practicing using AppStorage and other SwiftUI techniques."
            )
            .foregroundStyle(.white)
            .fontWeight(.medium)
            Spacer()
            Spacer()
        }
        .multilineTextAlignment(.center)
        .padding(24)
    }

    var NameView: some View {
        VStack {
            OnboardingTopBarView
            VStack(spacing: 24) {
                //Spacer()
                Text("What's your name?")
                    .font(.title.bold())
                    .foregroundStyle(.white)
                TextField("Enter your name", text: $name)
                    .frame(height: 56)
                    .font(.headline.bold())
                    .foregroundStyle(.black)
                    .padding(.horizontal)
                    .background(Color.white)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                Spacer()
                Spacer()
            }
            .padding(24)
        }
    }

    var AgeView: some View {
        VStack {
            OnboardingTopBarView
            VStack(spacing: 24) {
                //Spacer()
                Text("What's your age?")
                    .font(.title.bold())
                    .foregroundStyle(.white)
                Text("\(String(format:"%.0f", age)) Years Old")
                    .font(Font.largeTitle.bold())
                    .foregroundStyle(.white)
                    .overlay(
                        Capsule(style: .continuous)
                            .frame(height: 3)
                            .offset(y: 5)
                            .foregroundColor(.white),
                        alignment: .bottom
                    )
                Slider(value: $age, in: 18...100, step: 1)
                    .frame(height: 64)
                    .padding(.horizontal, 16)
                    .background(Color.white)
                    .tint(.blue)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                Spacer()
                Spacer()
            }
            .padding(24)
        }
    }

    var GenderView: some View {
        VStack {
            OnboardingTopBarView
            VStack(spacing: 24) {
                //Spacer()
                Text("What's your gender?")
                    .font(.title.bold())
                    .foregroundStyle(.white)
                HStack {
                    Text("Gender:")
                        .font(Font.headline.bold())
                    Spacer()
                    Picker("Gender", selection: $gender) {
                        ForEach(["Male", "Female"], id: \.self) {
                            Text($0).tag($0)
                                .font(.title.bold())
                                .foregroundStyle(.white)
                                .padding()
                                .background(Color(.systemGray6))
                                .clipShape(RoundedRectangle(cornerRadius: 16))
                                .padding([.horizontal], 24)
                                .clipped()
                                .shadow(
                                    color: Color.black.opacity(0.1),
                                    radius: 4
                                )
                        }
                    }
                    .pickerStyle(.menu)
                }
                .onTapGesture {
                    // opens picker area if needed
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.white)
                .clipShape(RoundedRectangle(cornerRadius: 16))
                Spacer()
                Spacer()
            }
            .padding(24)
        }
    }
}

// MARK: FUNCTIONS

extension OnboardingView {
    private func handleNextButtonPressed() {
        switch onboardingState {
        case 1:
            if name.count < 3 {
                //showAlert(
                //    title: "Your name must be at least 3 characters long! 😩"
                //)
                return
            }
        default:
            break
        }

        // GO TO NEXT SECTION
        if onboardingState == 3 {
            signIn()
        } else {
            isGoingBack = false
            withAnimation(.spring()) {
                onboardingState += 1
            }
        }
    }

    private func signIn() {
        currentUserName = name
        currentUserAge = Int(age)
        currentUserGender = gender
        isGoingBack = false
        withAnimation(.spring()) {
            currentUserSignedIn = true
        }
    }
}
