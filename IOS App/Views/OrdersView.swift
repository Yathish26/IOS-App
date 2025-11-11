import SwiftUI

struct OrdersView: View {
    var body: some View {
        NavigationStack {
            VStack {
                Text("Orders Screen")
                Text("This is the orders screen content")
            }
            .navigationTitle("Orders")
        }
    }
}

#Preview {
    OrdersView()
}