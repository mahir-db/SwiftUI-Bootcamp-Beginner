//
//  SheetsBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 22/11/2026.
//

import SwiftUI

struct SheetsBootcampView: View {

    @State var showSheet: Bool = false

    var body: some View {
        ZStack {
            Color.custom.ignoresSafeArea()

            VStack {
                Button {
                    showSheet.toggle()
                } label: {
                    Text("Pop-up Sheet")
                        .font(.largeTitle)
                        .bold()
                        .foregroundStyle(.white)
                        .padding()
                        .padding(.horizontal, 16)
                        .background(.black)
                        .cornerRadius(16)
                }
                //.fullScreenCover(isPresented: $showSheet) {
                //    SheetView()
                //}
                .sheet(isPresented: $showSheet) {
                    // DO NOT ADD CONDITIONAL LOGIC
                    SheetView()
                }
            }
        }
    }
}

struct SheetView: View {

    @Environment(\.presentationMode) var presentationMode

    var body: some View {
        ZStack {
            Color.red.ignoresSafeArea()
            VStack {
                HStack {
                    Button {
                        presentationMode.wrappedValue.dismiss()
                    } label: {
                        Circle()
                            .fill(.white)
                            .frame(width: 48, height: 48)
                            .overlay {
                                Image(systemName: "xmark")
                                    .foregroundStyle(.black)
                                    .font(.title)
                            }
                            .shadow(radius: 4)
                    }

                    Spacer()
                }
                .overlay {
                    Text("Sheet View")
                        .foregroundStyle(.white)
                        .font(.title)
                        .bold()
                }
                .padding(20)

                Text("Favorites")
                    .foregroundStyle(.white)
                    .font(.title)
                    .bold()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 16)

                RoundedRectangle(cornerRadius: 24)
                    .frame(maxWidth: .infinity, maxHeight: 100)
                    .padding(.horizontal, 16)
                    .overlay {
                        Text("Hello, World!")
                            .foregroundStyle(.white)
                            .font(.title)
                            .bold()
                    }

                Spacer()
            }
        }
    }
}

#Preview {
    SheetsBootcampView()
}
