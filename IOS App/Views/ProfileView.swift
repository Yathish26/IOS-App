import SwiftUI

struct ProfileView: View {
    var body: some View {
        NavigationStack {
            VStack {
                Text("Profile Screen")
                Text("This is the profile screen content")
            }
            .navigationTitle("Merchant Profile")
        }
    }
}

#Preview {
    ProfileView()
}