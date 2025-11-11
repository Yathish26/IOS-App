import SwiftUI

struct StoresView: View {
    var body: some View {
        NavigationStack {
            VStack {
                Text("Stores Screen")
                Text("This is the stores screen content")
            }
            .navigationTitle("Stores")
        }
    }
}

#Preview {
    StoresView()
}