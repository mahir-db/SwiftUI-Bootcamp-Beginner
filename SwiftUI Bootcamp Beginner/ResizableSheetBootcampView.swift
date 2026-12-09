//
//  ResizableSheetBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 9/12/2026.
//

import SwiftUI

struct ResizableSheetBootcampView: View {

    @State private var showSheet: Bool = false
    @State private var detents: PresentationDetent = .large

    var body: some View {
        ZStack {
            Color.green.opacity(0.88).ignoresSafeArea()

            Button {
                showSheet.toggle()
            } label: {
                Text("Open Sheet")
                    .padding()
                    .background(Color.blue)
                    .foregroundStyle(.white)
                    .clipShape(.capsule)
            }
            .sheet(isPresented: $showSheet) {
                MySheetView(detents: $detents)
                //.presentationDetents(
                //    [.fraction(0.5), .medium, .large],
                //    selection: $detents
                //)
                //.presentationDetents([.medium, .large])
                //.presentationDetents([
                //    .fraction(0.1), .height(300), .medium, .large,
                //])
                //.presentationDetents([.height(500)])
                //.presentationDetents(
                //    [.fraction(0.5), .medium, .large],
                //    selection: $detents
                //)
                //.presentationDragIndicator(.hidden)
                //.interactiveDismissDisabled()
            }
            .onAppear {
                showSheet = true
            }
        }
    }
}

struct MySheetView: View {

    @Binding var detents: PresentationDetent

    var body: some View {
        ZStack {
            Color.indigo.ignoresSafeArea()
            VStack(spacing: 16) {
                Button {
                    detents = .large
                } label: {
                    Text("Large")
                }

                Button {
                    detents = .medium
                } label: {
                    Text("Mediem")
                }

                Button {
                    detents = .height(345)
                } label: {
                    Text("345 PX")
                }

                Button {
                    detents = .fraction(0.2)
                } label: {
                    Text("20%")
                }
            }
            .font(.title2)
            .foregroundStyle(.white)
            .presentationDetents(
                [.fraction(0.2), .medium, .height(345), .large],
                selection: $detents
            )
            .presentationDragIndicator(.hidden)
        }
    }
}

#Preview {
    ResizableSheetBootcampView()
}
