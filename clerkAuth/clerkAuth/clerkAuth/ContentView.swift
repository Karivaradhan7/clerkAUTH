import SwiftUI
import ClerkKit
import ClerkKitUI

struct ContentView: View {

    @Environment(Clerk.self) private var clerk
    @State private var authIsPresented = false

    var body: some View {

        VStack(spacing: 20) {

            if let user = clerk.user {

                Text("Hello, \(user.id)")
                    .font(.title)

                UserButton()

            } else {

                Text("You are signed out")
                    .font(.title3)

                Button("Sign In") {
                    authIsPresented = true
                }
                .padding()
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(10)
            }
        }
        .sheet(isPresented: $authIsPresented) {
            AuthView()
        }
        .prefetchClerkImages()
        .padding()
    }
}

#Preview {
    ContentView()
        .environment(Clerk.shared)
}
