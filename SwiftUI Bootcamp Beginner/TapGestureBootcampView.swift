//
//  TapGestureBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 28/11/2026.
//

import SwiftUI

struct TapGestureBootcampView: View {

    @State private var isSelected: Bool = false
    @State private var isLike: Bool = false
    @State private var isPressed: Bool = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack {
                    RoundedRectangle(cornerRadius: 24)
                        .fill(isSelected ? Color.green : Color.yellow)
                        .frame(height: 200).overlay {
                            if isLike {
                                Image(systemName: "heart.fill")
                                    .resizable()
                                    .scaledToFit()
                                    .padding(66)
                                    .foregroundStyle(.red)
                                    //.scaleEffect(isLike ? 0.90 : 1.0)
                                    //.animation(.easeInOut(duration: 1.12), value: isLike)
                                    .scaleEffect(isLike ? 1 : 0.1)
                                    .opacity(isLike ? 1 : 0)
                                    .animation(
                                        .spring(
                                            response: 0.35,
                                            dampingFraction: 0.6
                                        ),
                                        value: isLike
                                    )
                            }
                        }
                        .onTapGesture(count: 2) {
                            //isSelected.toggle()

                            withAnimation(
                                .spring(response: 0.35, dampingFraction: 0.6)
                            ) {
                                isLike = true
                            }

                            DispatchQueue.main.asyncAfter(
                                deadline: .now() + 0.8
                            ) {
                                withAnimation(.easeOut(duration: 0.2)) {
                                    isLike = false
                                }
                            }
                        }

                    Button {
                        isSelected.toggle()
                    } label: {
                        Text("Button")
                            .font(Font.headline.bold())
                            .frame(maxWidth: .infinity)
                            .foregroundStyle(.white)
                            .padding(.vertical, 16)
                            .background(Color.blue)
                            .cornerRadius(24)
                    }

                    Text("Tap Gestion")
                        .font(Font.headline.bold())
                        .frame(maxWidth: .infinity)
                        .foregroundStyle(.white)
                        .padding(.vertical, 16)
                        .background(Color.blue)
                        .cornerRadius(24)
                        .onTapGesture {
                            isSelected.toggle()
                        }
                        .onTapGesture(count: 2) {
                            isLike = true
                            DispatchQueue.main.asyncAfter(deadline: .now() + 1)
                            {
                                isLike = false
                            }
                        }

                    Text("Custom TAP Gesture")
                        .font(.headline.bold())
                        .foregroundColor(.white)
                        .frame(height: 55)
                        .frame(maxWidth: .infinity)
                        .background(
                            RoundedRectangle(cornerRadius: 25)
                                .fill(
                                    isPressed
                                        ? Color.blue.opacity(0.7) : Color.blue
                                )
                        )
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
                                    isSelected.toggle()
                                }
                        )
                }
                .padding(.horizontal, 16)
            }
            .navigationTitle("Tag Gesture Bootcamp")
        }
    }
}

#Preview {
    TapGestureBootcampView()
}
