import SwiftUI

struct HomeView: View {
    var body: some View {
        NavigationStack {
            List {
                // Data sources to simplify type-checking
                let categories: [(name: String, symbol: String)] = [
                    ("Fruits", "apple.logo"),
                    ("Veggies", "leaf.fill"),
                    ("Dairy", "carton.fill"),
                    ("Snacks", "takeoutbag.and.cup.and.straw.fill"),
                    ("Bakery", "bag.fill"),
                    ("Meat", "fork.knife"),
                    ("Beverages", "cup.and.saucer.fill")
                ]
                let bannerTitles: [String] = ["Up to 40% OFF", "Free Delivery", "Fresh Picks Today"]
                let bannerSubtitles: [String] = ["On daily essentials", "on orders over $20", "Handpicked and delivered fast"]
                let productNames: [String] = ["Fresh Carrots", "Snack Combo", "Milk Pack", "Organic Greens", "Hot Coffee", "Grocery Bag"]
                let productIcons: [String] = ["carrot.fill", "takeoutbag.and.cup.and.straw.fill", "carton.fill", "leaf.fill", "cup.and.saucer.fill", "bag.fill"]
                let productPrices: [Double] = [2.49, 5.99, 1.49, 3.79, 2.99, 9.99]

                // Delivery Header + Search
                Section {
                    VStack(alignment: .leading, spacing: 12) {
                        HStack(alignment: .top) {
                            VStack(alignment: .leading, spacing: 4) {
                                Text("Deliver to")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                                HStack(spacing: 6) {
                                    Image(systemName: "mappin.and.ellipse")
                                        .foregroundStyle(.red)
                                    Text("Home - 221B Baker Street")
                                        .font(.headline)
                                        .lineLimit(1)
                                }
                            }
                            Spacer()
                            Button {
                                // TODO: open offers
                            } label: {
                                Label("Offers", systemImage: "tag.fill")
                                    .labelStyle(.iconOnly)
                                    .padding(8)
                                    .background(.ultraThinMaterial, in: Circle())
                            }
                        }

                        HStack(spacing: 8) {
                            Image(systemName: "magnifyingglass")
                                .foregroundStyle(.secondary)
                            Text("Search for milk, bread, fruits…")
                                .foregroundStyle(.secondary)
                            Spacer()
                            Image(systemName: "mic.fill")
                                .foregroundStyle(.secondary)
                        }
                        .padding(12)
                        .background(.thinMaterial, in: RoundedRectangle(cornerRadius: 12))
                    }
                    .padding(.vertical, 6)
                }
                .listRowSeparator(.hidden)

                // Quick Categories Chips
                Section {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 10) {
                            ForEach(Array(categories.enumerated()), id: \.0) { (_, item) in
                                HStack(spacing: 6) {
                                    Image(systemName: item.symbol)
                                    Text(item.name)
                                }
                                .padding(.horizontal, 12)
                                .padding(.vertical, 8)
                                .background(Color(.systemGray6), in: Capsule())
                            }
                        }
                        .padding(.vertical, 4)
                    }
                }
                .listRowInsets(EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0))

                // Promo Banners
                Section {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 16) {
                            ForEach(0..<3) { idx in
                                ZStack(alignment: .bottomLeading) {
                                    RoundedRectangle(cornerRadius: 16)
                                        .fill(LinearGradient(colors: [.purple.opacity(0.8), .blue.opacity(0.8)], startPoint: .topLeading, endPoint: .bottomTrailing))
                                        .frame(width: 280, height: 140)
                                    VStack(alignment: .leading, spacing: 6) {
                                        Text(bannerTitles[idx])
                                            .font(.headline)
                                            .foregroundStyle(.white)
                                        Text(bannerSubtitles[idx])
                                            .font(.caption)
                                            .foregroundStyle(.white.opacity(0.9))
                                    }
                                    .padding()
                                }
                            }
                        }
                        .padding(.vertical, 6)
                        .padding(.horizontal, 2)
                    }
                }
                .listRowInsets(EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0))

                // Popular near you
                Section("Popular near you") {
                    ForEach(0..<6) { idx in
                        HStack(alignment: .top, spacing: 12) {
                            RoundedRectangle(cornerRadius: 10)
                                .fill(Color(.systemGray5))
                                .frame(width: 72, height: 72)
                                .overlay(
                                    Image(systemName: productIcons[idx])
                                        .font(.title2)
                                        .foregroundStyle(.secondary)
                                )

                            VStack(alignment: .leading, spacing: 6) {
                                Text(productNames[idx])
                                    .font(.headline)
                                Text("Delivery in 15-25 mins")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                                HStack {
                                    let price = productPrices[idx]
                                    Text("$" + String(format: "%.2f", price))
                                        .font(.subheadline.bold())
                                    Spacer()
                                    Button {
                                        // TODO: add to cart
                                    } label: {
                                        Text("Add")
                                            .font(.subheadline.weight(.semibold))
                                            .padding(.horizontal, 14)
                                            .padding(.vertical, 6)
                                            .background(.blue, in: Capsule())
                                            .foregroundStyle(.white)
                                    }
                                }
                            }
                        }
                        .padding(.vertical, 6)
                    }
                }
            }
            .listStyle(.insetGrouped)
            .navigationTitle("Home")
        }
    }
}

#Preview {
    HomeView()
}
