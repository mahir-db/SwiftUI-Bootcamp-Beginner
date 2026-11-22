//
//  PopoverBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 22/11/2026.
//

import SwiftUI

struct PopoverBootcampView: View {

    @State var showNewScreen: Bool = false

    var body: some View {
        ZStack {
            Color.orange.ignoresSafeArea()

            VStack {
                Button {
                    showNewScreen.toggle()
                } label: {
                    Text("Show New Screen")
                        .font(.largeTitle)
                        .foregroundStyle(.white)
                        .padding()
                        .background(.blue)
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                }
                Spacer()
            }
            // METHOD 1 - SHEET
            //.sheet(isPresented: $showNewScreen) {
            //    NewScreen(showNewScreen: $showNewScreen)
            //}

            // METHOD 2 - TRANSITION
            //ZStack {
            //    if showNewScreen {
            //        NewScreen(showNewScreen: $showNewScreen)
            //            .padding(.top, 8)
            //            .transition(.move(edge: .bottom))
            //            .animation(.spring, value: showNewScreen)
            //    }
            //}
            //.zIndex(2.0)

            // METHOD 3 - ANIMATION OFFSET
            GeometryReader { geometry in
                NewScreen(showNewScreen: $showNewScreen)
                    //.padding(.top, 100)
                    .offset(y: showNewScreen ? 20 : geometry.size.height)
                    .animation(.spring, value: showNewScreen)
            }
        }
    }
}

struct NewScreen: View {

    @Environment(\.presentationMode) var presentationMode
    @Binding var showNewScreen: Bool

    var body: some View {
        ZStack(alignment: .topLeading) {
            Color.purple.ignoresSafeArea()

            Button {
                //presentationMode.wrappedValue.dismiss()
                showNewScreen.toggle()
            } label: {
                Circle()
                    .fill(.white)
                    .frame(width: 48, height: 48)
                    .padding()
                    .overlay {
                        Image(systemName: "xmark")
                            .foregroundStyle(.black)
                            .font(.title)
                    }
            }

        }
    }
}

#Preview {
    PopoverBootcampView()
}
