import SwiftUI

struct ContentView: View {
    var body: some View {
        // 1. Use a NavigationStack for a standard iOS/macOS layout
        NavigationStack {
            // 2. Use a List for structured, scrollable content that looks professional
            List {
                // Featured/Hero Section
                Section {
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Welcome to")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)

                        // The main title/logo for the app
                        Text("Mega Zone")
                            .font(.system(size: 44, weight: .bold, design: .rounded))
                            .gradientForeground(colors: [.blue, .purple]) // A custom modifier for flair

                        Text("Your daily dose of inspiration and productivity.")
                            .font(.title3)
                            .lineLimit(2)
                    }
                    .padding(.vertical, 10)
                }
                .listRowSeparator(.hidden) // Remove separators for a cleaner section look

                // Quick Actions Section
                Section("Quick Actions") {
                    // Use a Label for a clean icon + text look
                    Label("View Dashboard", systemImage: "square.grid.2x2")
                    Label("Start New Project", systemImage: "plus.circle.fill")
                        .foregroundStyle(.green)
                    Label("Check Notifications", systemImage: "bell.badge")
                }

                // Content Section
                Section("Your Content") {
                    ForEach(0..<3) { item in
                        HStack {
                            Image(systemName: "folder.fill")
                                .foregroundStyle(.orange)
                            Text("Project Folder \(item + 1)")
                            Spacer()
                            Image(systemName: "chevron.right")
                                .foregroundStyle(.tertiary)
                        }
                    }
                }
            }
            .listStyle(.insetGrouped) // A modern list style
            .navigationTitle("Home") // Set the navigation bar title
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
