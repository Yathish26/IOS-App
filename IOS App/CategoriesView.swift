import SwiftUI

struct CategoriesView: View {
    var body: some View {
        NavigationStack {
            List {
                Section {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Browse Categories")
                            .font(.title2.bold())
                        Text("Explore different areas of Mega Zone.")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    .padding(.vertical, 8)
                }
                .listRowSeparator(.hidden)

                // Placeholder items
                Label("Inspiration", systemImage: "sparkles")
                Label("Productivity", systemImage: "bolt.fill")
                Label("Learning", systemImage: "book.fill")
            }
            .listStyle(.insetGrouped)
            .navigationTitle("Categories")
        }
    }
}

#Preview {
    CategoriesView()
}
