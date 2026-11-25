//
//  AlertBootcampView.swift
//  SwiftUI Bootcamp Beginner
//
//  Created by Mahir Debeche on 23/11/2026.
//

import SwiftUI

struct AlertBootcampView: View {

    @State private var backgroundColor: Color = .yellow
    @State private var customAlert: CustomAlert?

    enum CustomAlert {
        case success(primaryAction: () -> Void, secondaryAction: () -> Void)
        case failure(primaryAction: () -> Void, secondaryAction: () -> Void)
        case custom(
            String,
            String,
            primaryAction: () -> Void,
            secondaryAction: () -> Void
        )

        var title: String {
            switch self {
            case .success: "Bootcamp accepted!"
            case .failure: "Deleting is not allowed"
            case .custom(let title, _, _, _): title
            }
        }

        var message: String {
            switch self {
            case .success: "You successfully been accepted to new bootcamp!"
            case .failure: "You can't delete this item"
            case .custom(_, let message, _, _): message
            }
        }

        var primaryTitle: String {
            switch self {
            case .success: "Accept"
            case .failure: "Force Deleting"
            case .custom(let title, _, _, _): title
            }
        }

        var primaryAction: () -> Void {
            switch self {
            case .success(let p, _), .failure(let p, _):
                return p
            case .custom(_, _, let p, _):
                return p
            }
        }

        var secondaryAction: () -> Void {
            switch self {
            case .success(_, let s), .failure(_, let s):
                return s
            case .custom(_, _, _, let s):
                return s
            }
        }
    }

    // Binding that drives isPresented from the optional item
    private var isShowingAlert: Binding<Bool> {
        Binding(
            get: { customAlert != nil },
            set: { if !$0 { customAlert = nil } }
        )
    }

    var body: some View {
        ZStack {
            backgroundColor.ignoresSafeArea()

            VStack(spacing: 16) {
                alertButton(title: "Success Alert", color: .green) {
                    customAlert = .success(
                        primaryAction: { backgroundColor = .green },
                        secondaryAction: { backgroundColor = .yellow }
                    )
                }

                alertButton(title: "Failure Alert", color: .red) {
                    customAlert = .failure(
                        primaryAction: { backgroundColor = .red },
                        secondaryAction: { backgroundColor = .yellow }
                    )
                }

                alertButton(title: "Custom Alert", color: .blue) {
                    customAlert = .custom(
                        "Custom Title",
                        "Custom Message",
                        primaryAction: { backgroundColor = .blue },
                        secondaryAction: { backgroundColor = .yellow }
                    )
                }
            }
            .alert(
                customAlert?.title ?? "",
                isPresented: isShowingAlert,
                presenting: customAlert
            ) { alert in
                Button(alert.primaryTitle, role: .destructive) {
                    alert.primaryAction()
                }
                Button("Cancel", role: .cancel) {
                    alert.secondaryAction()
                }
            } message: { alert in
                Text(alert.message)
            }
        }
    }

    // Reusable button to remove the repeated styling
    private func alertButton(
        title: String,
        color: Color,
        action: @escaping () -> Void
    ) -> some View {
        Button(action: action) {
            Text(title.capitalized)
                .frame(width: 150)
                .foregroundStyle(.white)
                .font(.title3)
                .bold()
                .padding()
                .background(color)
                .clipShape(RoundedRectangle(cornerRadius: 16))
                .overlay {
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color.black, lineWidth: 0.25)
                }
                .shadow(radius: 4)
        }
    }
}

#Preview {
    AlertBootcampView()
}
