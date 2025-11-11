import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Label("Home", systemImage: "house")
                }

            StoresView()
                .tabItem {
                    Label("Stores", systemImage: "storefront")
                }

            OrdersView()
                .tabItem {
                    Label("Orders", systemImage: "list.bullet")
                }

            ProfileView()
                .tabItem {
                    Label("Profile", systemImage: "person")
                }
        }
    }
}

// Custom View Modifier for a gradient text effect
extension View {
    func gradientForeground(colors: [Color]) -> some View {
        self.overlay(
            LinearGradient(
                colors: colors,
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .mask(self) // Use the text as a mask for the gradient
        )
    }
}

#Preview {
    ContentView()
}
