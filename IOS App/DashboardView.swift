import SwiftUI

struct DashboardView: View {
    var body: some View {
        List {
            Section {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Dashboard")
                        .font(.largeTitle.bold())
                    Text("Overview of your key metrics and shortcuts.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                .padding(.vertical, 8)
            }
            .listRowSeparator(.hidden)

            Section("Metrics") {
                Label("Tasks Completed", systemImage: "checkmark.circle.fill")
                Label("Active Projects", systemImage: "folder.fill")
                Label("Notifications", systemImage: "bell")
            }

            Section("Shortcuts") {
                Label("Create Task", systemImage: "plus.circle")
                Label("Open Reports", systemImage: "doc.text.magnifyingglass")
            }
        }
        .listStyle(.insetGrouped)
        .navigationTitle("Dashboard")
    }
}

#Preview {
    NavigationStack {
        DashboardView()
    }
}
