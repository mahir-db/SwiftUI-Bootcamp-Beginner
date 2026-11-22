//
//  TransitionBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 22/11/2026.
//

import SwiftUI

struct TransitionBootcampView: View {

    @State var showView: Bool = false
    var body: some View {
        ZStack(alignment: .bottom) {
            VStack {
                Button("Button") {
                    withAnimation(.easeInOut) {
                        showView.toggle()
                    }
                }
                Spacer()
            }

            if showView {
                RoundedRectangle(cornerRadius: 24)
                    .fill(.blue)
                    //.frame(height: UIScreen.main.bounds.height * 0.5) old way (deprecated)
                    .containerRelativeFrame(Axis.Set.vertical) { size, _ in
                        size * 0.5
                    }
                    //.transition(.slide)
                    //.transition(.scale)
                    .transition(
                        .asymmetric(
                            insertion: .move(edge: .bottom),
                            //removal: AnyTransition.opacity.animation(.easeInOut)
                            removal: .move(edge: .bottom)
                        )
                    )
            }
        }
        .ignoresSafeArea(edges: .bottom)
    }
}

#Preview {
    TransitionBootcampView()
}
