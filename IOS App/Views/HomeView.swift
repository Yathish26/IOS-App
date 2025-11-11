import SwiftUI

struct Product: Identifiable {
    let id = UUID()
    let name: String
    let price: String
    let image: String
}

struct HomeView: View {
    // Dummy data
    let banners = ["Fresh Produce", "Dairy & Eggs", "Snacks & Beverages", "Household Essentials"]
    let nearbyStores = ["Local Grocery", "Fresh Mart", "Quick Shop", "Super Store", "Super Market", "Daily Needs", "Corner Shop", "Mega Store"]
    let trendingProducts = [
        Product(name: "Apple", price: "₹299", image: "apple"),
        Product(name: "Banana", price: "₹149", image: "banana"),
        Product(name: "Milk", price: "₹399", image: "milk"),
        Product(name: "Bread", price: "₹249", image: "bread"),
        Product(name: "Eggs", price: "₹499", image: "egg"),
        Product(name: "Cheese", price: "₹599", image: "cheese")
    ]
    
    @State private var searchText = ""
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // Top bar
                    HStack {
                        Image(systemName: "location.fill")
                            .foregroundColor(.orange)
                        Text("Deliver to: New York, NY")
                            .font(.subheadline)
                        Spacer()
                        Image(systemName: "person.circle")
                            .foregroundColor(.orange)
                    }
                    .padding(.horizontal)
                    
                    // Search
                    HStack {
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(.gray)
                        TextField("Search for products, stores...", text: $searchText)
                            .textFieldStyle(.plain)
                    }
                    .padding()
                    .background(.ultraThinMaterial)
                    .cornerRadius(10)
                    .padding(.horizontal)
                    
                    // Hero Banners
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 15) {
                            ForEach(banners, id: \.self) { banner in
                                ZStack {
                                    RoundedRectangle(cornerRadius: 15)
                                        .fill(Color.orange.opacity(0.8))
                                        .frame(width: 300, height: 150)
                                        .shadow(radius: 5)
                                    VStack {
                                        Spacer()
                                        Text(banner)
                                            .font(.title2)
                                            .fontWeight(.bold)
                                            .foregroundColor(.white)
                                        Text("Up to 50% off")
                                            .font(.subheadline)
                                            .foregroundColor(.white.opacity(0.8))
                                        Spacer()
                                    }
                                    .padding()
                                }
                            }
                        }
                        .padding(.horizontal)
                    }
                    
                    // Nearby Stores
                    Text("Nearby Stores")
                        .font(.headline)
                        .padding(.horizontal)
                    
                    LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 3), spacing: 15) {
                        ForEach(0..<9, id: \.self) { index in
                            if index < nearbyStores.count {
                                VStack {
                                    Image(systemName: "storefront")
                                        .resizable()
                                        .frame(width: 30, height: 30)
                                        .foregroundColor(.orange)
                                    Text(nearbyStores[index])
                                        .font(.caption)
                                        .multilineTextAlignment(.center)
                                }
                                .frame(height: 60)
                                .padding(5)
                                .background(.ultraThinMaterial)
                                .cornerRadius(8)
                                .shadow(radius: 2)
                            } else {
                                VStack {
                                    Image(systemName: "arrow.right")
                                        .resizable()
                                        .frame(width: 30, height: 30)
                                        .foregroundColor(.orange)
                                    Text("View all")
                                        .font(.caption)
                                        .multilineTextAlignment(.center)
                                }
                                .frame(height: 60)
                                .padding(5)
                                .background(.ultraThinMaterial)
                                .cornerRadius(8)
                                .shadow(radius: 2)
                            }
                        }
                    }
                    .padding(.horizontal)
                    
                    // Trending Products
                    Text("Trending Products")
                        .font(.headline)
                        .padding(.horizontal)
                    
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 15) {
                            ForEach(trendingProducts) { product in
                                VStack {
                                    Image(systemName: product.image)
                                        .resizable()
                                        .frame(width: 50, height: 50)
                                        .foregroundColor(.orange)
                                    Text(product.name)
                                        .font(.subheadline)
                                        .fontWeight(.medium)
                                    Text(product.price)
                                        .foregroundColor(.green)
                                        .font(.caption)
                                }
                                .padding()
                                .background(.ultraThinMaterial)
                                .cornerRadius(10)
                                .shadow(radius: 2)
                                .frame(width: 120)
                            }
                        }
                        .padding(.horizontal)
                    }
                    
                    // Additional section: Categories
                    Text("Shop by Category")
                        .font(.headline)
                        .padding(.horizontal)
                    
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 15) {
                            ForEach(["Fruits", "Vegetables", "Beverages", "Snacks"], id: \.self) { category in
                                VStack {
                                    Image(systemName: "circle.grid.3x3.fill")
                                        .resizable()
                                        .frame(width: 40, height: 40)
                                        .foregroundColor(.orange)
                                    Text(category)
                                        .font(.caption)
                                }
                                .frame(width: 70, height: 70)
                                .padding()
                                .background(.ultraThinMaterial)
                                .cornerRadius(10)
                                .shadow(radius: 2)
                            }
                        }
                        .padding(.horizontal)
                    }
                }
                .padding(.vertical)
            }
            .background(LinearGradient(colors: [Color.white.opacity(0.8), Color.gray.opacity(0.1)], startPoint: .top, endPoint: .bottom))
        }
    }
}

#Preview {
    HomeView()
}