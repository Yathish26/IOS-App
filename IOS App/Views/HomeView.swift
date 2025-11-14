import SwiftUI
import Lottie

struct Product: Identifiable, Codable {
    let id: String
    let name: String
    let thumbnail: String?
    let pricing: Pricing?
    let storeId: String?
    let storeName: String?
    let storeLogo: String?
    
    struct Pricing: Codable {
        let mrp: Double?
    }
}

struct CartItem: Identifiable, Codable {
    let id: String
    var quantity: Int
    let product: Product
}

struct Category: Identifiable, Codable {
    let id: String
    let name: String
    let iconImage: String?
    let lottieSource: String?
    let isNew: Bool
}

struct Store: Identifiable {
    let id: String
    let name: String
    let logo: String
    let subtitle: String?
    let subtitleColor: Color?
    let isNew: Bool
}

struct HomeView: View {
    @State private var selectedCategory = "all"
    @State private var cartItems: [CartItem] = []
    @State private var isLoading = true
    @State private var hasError = false
    @State private var categories: [Category] = []
    @State private var bounceScale: CGFloat = 1.0
    @State private var isConnected = true
    @State private var nearbyStores: [Store] = [
        Store(id: "1", name: "Fresh Mart", logo: "https://cdn.dribbble.com/userupload/32457499/file/original-10dd55c1ef8aeddc6afb68b0a6fed3f3.png", subtitle: "By 10:00am", subtitleColor: nil, isNew: true),
        Store(id: "2", name: "Quick Snacks", logo: "https://media.istockphoto.com/id/1289609842/vector/grocery-paper-bag-with-food-design-reusable-produce-bag-with-healthy-vegan-vegetarian-food.jpg?s=612x612&w=0&k=20&c=9hzs1nojO_7HU5pbtQFjDrrPyBiXrhQFPG8HaEPKdaw=", subtitle: "No markups", subtitleColor: .yellow, isNew: false),
        Store(id: "3", name: "Daily Needs", logo: "https://www.shutterstock.com/image-vector/vector-advertising-tag-daily-fresh-600nw-2237731963.jpg", subtitle: "₹5 off", subtitleColor: .yellow, isNew: false),
        Store(id: "4", name: "Super Store", logo: "https://i.pinimg.com/736x/6f/f5/42/6ff542d576e86d21af43d6cf3f3b89a1.jpg", subtitle: "By 6:00am", subtitleColor: nil, isNew: false),
        Store(id: "5", name: "Snack Corner", logo: "https://marketplace.canva.com/EAFzje8Pffo/1/0/1600w/canva-colorful-illustrative-organic-grocery-online-shop-logo-Alka_dqR_gQ.jpg", subtitle: "No markups", subtitleColor: .yellow, isNew: false),
        Store(id: "6", name: "Corner Shop", logo: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSE3qCPL1Azu4PGwUBhtqZTPWSC9qK548JSIg&s", subtitle: "By 8:30am", subtitleColor: nil, isNew: false),
        Store(id: "7", name: "Mega Mart", logo: "https://play-lh.googleusercontent.com/ZGkYgpg7SY0Lnv8cT66qEPovt2BAgDhuD0u3GziXYxIwGymZ1_nRudjvKZ_G0DAvBw", subtitle: "₹10 off", subtitleColor: .yellow, isNew: false)
    ]
    @State private var nearbyProducts: [Product] = []
    
    private let apiBaseURL = "http://192.168.0.166:5001"
    
    private let allCategories = [
        Category(id: "all", name: "All", iconImage: "https://img.icons8.com/?size=100&id=cm8OKbUZ7t8D&format=png&color=000000", lottieSource: nil, isNew: false),
        Category(id: "fresh", name: "Fresh", iconImage: "https://img.icons8.com/?size=100&id=mt7n5rI8STz8&format=png&color=000000", lottieSource: nil, isNew: false),
        Category(id: "kids", name: "Hot Deals", iconImage: nil, lottieSource: "Sale", isNew: false),
        Category(id: "electronics", name: "Electronics", iconImage: "https://img.icons8.com/?size=100&id=Yuy5afbK3Pn9&format=png&color=000000", lottieSource: nil, isNew: false),
        Category(id: "home", name: "Home", iconImage: "https://img.icons8.com/?size=100&id=fSVp4a58MbGQ&format=png&color=000000", lottieSource: nil, isNew: false),
        Category(id: "snacks", name: "Snacks", iconImage: "https://img.icons8.com/?size=100&id=pzqFvSJfEXdD&format=png&color=000000", lottieSource: nil, isNew: false),
        Category(id: "gifts", name: "Gift", iconImage: "https://img.icons8.com/?size=100&id=S8xAiqv9WRp0&format=png&color=000000", lottieSource: nil, isNew: false)
    ]
    
    private let categoryColors: [String: [Color]] = [
        "all": [Color(hex: "#DFEC30"), .white],
        "fresh": [.green, .white],
        "gifts": [.red, .white],
        "electronics": [.blue, .white],
        "home": [.purple, .white],
        "kids": [.red, .white],
        "snacks": [.orange, .white],
        "fashion": [.pink, .white]
    ]
    
    private let categoryTint: [String: Color] = [
        "all": Color(hex: "#f6fff4"),
        "fresh": Color(hex: "#e4faf1"),
        "gifts": Color(hex: "#FEE2E2"),
        "electronics": Color(hex: "#e6f7fa"),
        "home": Color(hex: "#f3f0f8"),
        "kids": Color(hex: "#FEE2E2"),
        "snacks": Color(hex: "#FED7AA"),
        "fashion": Color(hex: "#fdeff3")
    ]
    
    var body: some View {
        NavigationStack {
            ZStack {
                ScrollView {
                    VStack(spacing: 0) {
                        // Top Bar (GradientBlock equivalent)
                        topBar
                        
                        // Category Tabs
                        categoryTabs
                        
                        // Content based on selected category
                        if selectedCategory == "all" {
                            allCategoryContent
                        } else {
                            categorySectionContent
                        }
                        
                        Spacer().frame(height: 100)
                    }
                }
                .background(categoryTint[selectedCategory] ?? Color(hex: "#f6fff4"))
                
                // Floating Cart Button
                floatingCartButton
                
                // No Internet Overlay
                if !isConnected || hasError {
                    noInternetView
                }
            }
            .onAppear {
                fetchData()
                loadCart()
            }
        }
    }
    
    private var topBar: some View {
        ZStack {
            LinearGradient(colors: categoryColors[selectedCategory] ?? [Color.white.opacity(0.7), Color.blue.opacity(0.7)], startPoint: .top, endPoint: .bottom)
                .frame(height: 120)
            
            VStack(spacing: 10) {
                HStack {
                    Button(action: { /* Location press */ }) {
                        HStack {
                            Image(systemName: "location.fill")
                                .foregroundColor(.green)
                            Text("Set delivery location")
                                .foregroundColor(.green)
                                .font(.subheadline)
                            Image(systemName: "chevron.down")
                                .foregroundColor(.green)
                        }
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(Color.white.opacity(0.7))
                        .cornerRadius(20)
                    }
                    
                    Spacer()
                    
                    Button(action: { /* Wishlist */ }) {
                        Image(systemName: "heart")
                            .foregroundColor(.black)
                            .padding(8)
                            .background(Color.white.opacity(0.3))
                            .clipShape(Circle())
                    }
                }
                .padding(.horizontal)
                
                // Search Bar
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(.gray)
                    TextField("Search for Fresh Fruits", text: .constant(""))
                        .textFieldStyle(.plain)
                }
                .padding()
                .background(Color.white.opacity(0.8))
                .cornerRadius(10)
                .padding(.horizontal)
            }
            .padding(.top, 50)
        }
    }
    
    private var categoryTabs: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 4) {
                ForEach(allCategories) { category in
                    Button(action: {
                        selectedCategory = category.id
                    }) {
                        VStack(spacing: 4) {
                            ZStack {
                                if let lottie = category.lottieSource {
                                    LottieView(animation: LottieAnimation.named(lottie))
                                        .loopMode(.loop)
                                        .frame(width: 28, height: 28)
                                } else if let icon = category.iconImage {
                                    AsyncImage(url: URL(string: icon)) { image in
                                        image.resizable()
                                    } placeholder: {
                                        Image(systemName: "circle")
                                    }
                                    .frame(width: 28, height: 28)
                                    .foregroundColor(selectedCategory == category.id ? categoryColors[category.id]?[1] ?? .green : .black)
                                }
                            }
                            Text(category.name)
                                .font(.caption)
                                .foregroundColor(selectedCategory == category.id ? categoryColors[category.id]?[1] ?? .green : .black)
                        }
                        .frame(width: 75, height: 60)
                        .background(selectedCategory == category.id ? (categoryColors[category.id]?[0] ?? .green).opacity(0.1) : Color.clear)
                        .cornerRadius(16)
                    }
                }
            }
            .padding(.horizontal, 4)
        }
        .background(Color.white)
    }
    
    private var allCategoryContent: some View {
        VStack(spacing: 16) {
            // Merchant Ads Carousel
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 10) {
                    ForEach(0..<3) { _ in
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color.gray.opacity(0.2))
                            .frame(width: 288, height: 112)
                    }
                }
                .padding(.horizontal)
            }
            
            // Nearby Stores
            VStack(alignment: .leading, spacing: 12) {
                Text("Nearby Stores")
                    .font(.headline)
                    .padding(.horizontal)
                
                LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 4), spacing: 16) {
                    ForEach(nearbyStores.prefix(7)) { store in
                        VStack {
                            ZStack {
                                AsyncImage(url: URL(string: store.logo)) { image in
                                    image.resizable()
                                } placeholder: {
                                    Image(systemName: "storefront")
                                }
                                .frame(width: 60, height: 60)
                                .cornerRadius(12)
                                
                                if store.isNew {
                                    Text("New")
                                        .font(.caption)
                                        .foregroundColor(.white)
                                        .padding(.horizontal, 6)
                                        .padding(.vertical, 2)
                                        .background(Color.black)
                                        .cornerRadius(8)
                                        .offset(y: -30)
                                }
                            }
                            
                            Text(store.name)
                                .font(.caption)
                                .multilineTextAlignment(.center)
                            
                            if let subtitle = store.subtitle {
                                Text(subtitle)
                                    .font(.caption)
                                    .foregroundColor(store.subtitleColor ?? .gray)
                                    .padding(.horizontal, 4)
                                    .padding(.vertical, 1)
                                    .background(store.subtitleColor?.opacity(0.2) ?? Color.clear)
                                    .cornerRadius(4)
                            }
                        }
                    }
                    
                    // Show All Button
                    VStack {
                        Image(systemName: "arrow.right")
                            .resizable()
                            .frame(width: 24, height: 24)
                            .foregroundColor(.green)
                            .frame(width: 60, height: 60)
                            .background(Color.gray.opacity(0.1))
                            .cornerRadius(12)
                        
                        Text("Show all")
                            .font(.caption)
                        
                        Text("82 stores")
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                }
                .padding(.horizontal)
            }
            
            // Nearby Store Products
            nearbyProductsSection
        }
    }
    
    private var nearbyProductsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("Products from Nearby Store")
                    .font(.headline)
                Spacer()
                Button("View all") {
                    // Navigate to store
                }
                .foregroundColor(.gray)
            }
            .padding(.horizontal)
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(nearbyProducts) { product in
                        productCard(product: product)
                    }
                }
                .padding(.horizontal)
            }
        }
    }
    
    private func productCard(product: Product) -> some View {
        let cartItem = cartItems.first { $0.id == product.id }
        let quantity = cartItem?.quantity ?? 0
        
        return ZStack(alignment: .topTrailing) {
            VStack {
                AsyncImage(url: URL(string: product.thumbnail ?? "")) { image in
                    image.resizable()
                } placeholder: {
                    Image(systemName: "photo")
                }
                .frame(height: 80)
                .cornerRadius(8)
                
                Text(product.name)
                    .font(.subheadline)
                    .multilineTextAlignment(.center)
                    .lineLimit(2)
                
                Text("₹\(product.pricing?.mrp ?? 0, specifier: "%.0f")")
                    .font(.subheadline)
                    .foregroundColor(.green)
            }
            .padding()
            .background(Color.white)
            .cornerRadius(12)
            .shadow(radius: 2)
            
            // Cart controls
            if quantity > 0 {
                HStack(spacing: 8) {
                    Button(action: { removeFromCart(productId: product.id) }) {
                        Image(systemName: "minus")
                            .foregroundColor(.green)
                            .frame(width: 32, height: 32)
                            .background(Color.white)
                            .clipShape(Circle())
                    }
                    
                    Text("\(quantity)")
                        .font(.headline)
                        .foregroundColor(.green)
                        .frame(minWidth: 32)
                    
                    Button(action: { addToCart(product: product) }) {
                        Image(systemName: "plus")
                            .foregroundColor(.green)
                            .frame(width: 32, height: 32)
                            .background(Color.white)
                            .clipShape(Circle())
                    }
                }
                .padding(.horizontal, 4)
                .padding(.vertical, 4)
                .background(Color.white)
                .cornerRadius(16)
                .shadow(radius: 2)
                .offset(y: -16)
            } else {
                Button(action: { addToCart(product: product) }) {
                    Image(systemName: "plus")
                        .foregroundColor(.green)
                        .frame(width: 32, height: 32)
                        .background(Color.white)
                        .clipShape(Circle())
                }
                .offset(y: -16)
            }
        }
        .frame(width: 160)
    }
    
    private var categorySectionContent: some View {
        VStack {
            switch selectedCategory {
            case "fresh":
                freshSection
            case "kids":
                hotSalesSection
            case "electronics":
                electronicsSection
            case "home":
                homeSection
            case "snacks":
                snacksSection
            case "gifts":
                giftSection
            default:
                Text("Coming Soon")
                    .font(.title)
                    .foregroundColor(.gray)
            }
        }
    }
    
    private var freshSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Fresh")
                .font(.title)
                .fontWeight(.bold)
                .padding(.horizontal)
            
            Text("Freshly picked, delivered fast")
                .foregroundColor(.gray)
                .padding(.horizontal)
            
            // Category chips
            ScrollView(.horizontal, showsIndicators: false) {
                HStack {
                    ForEach(["Fruits", "Vegetables", "Dairy", "Bakery"], id: \.self) { chip in
                        Text(chip)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(Color.green.opacity(0.1))
                            .foregroundColor(.green)
                            .cornerRadius(20)
                    }
                }
                .padding(.horizontal)
            }
            
            // Products grid
            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 3), spacing: 16) {
                ForEach(nearbyProducts) { product in
                    productCard(product: product)
                }
            }
            .padding(.horizontal)
        }
    }
    
    private var hotSalesSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Hot Deals")
                .font(.title)
                .fontWeight(.bold)
                .padding(.horizontal)
            
            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 2), spacing: 16) {
                ForEach(nearbyProducts) { product in
                    productCard(product: product)
                }
            }
            .padding(.horizontal)
        }
    }
    
    private var electronicsSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Electronics")
                .font(.title)
                .fontWeight(.bold)
                .padding(.horizontal)
            
            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 2), spacing: 16) {
                ForEach(nearbyProducts) { product in
                    productCard(product: product)
                }
            }
            .padding(.horizontal)
        }
    }
    
    private var homeSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Home Essentials")
                .font(.title)
                .fontWeight(.bold)
                .padding(.horizontal)
            
            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 2), spacing: 16) {
                ForEach(nearbyProducts) { product in
                    productCard(product: product)
                }
            }
            .padding(.horizontal)
        }
    }
    
    private var snacksSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Snacks")
                .font(.title)
                .fontWeight(.bold)
                .padding(.horizontal)
            
            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 2), spacing: 16) {
                ForEach(nearbyProducts) { product in
                    productCard(product: product)
                }
            }
            .padding(.horizontal)
        }
    }
    
    private var giftSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Gifts")
                .font(.title)
                .fontWeight(.bold)
                .padding(.horizontal)
            
            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 2), spacing: 16) {
                ForEach(nearbyProducts) { product in
                    productCard(product: product)
                }
            }
            .padding(.horizontal)
        }
    }
    
    private var floatingCartButton: some View {
        VStack {
            Spacer()
            HStack {
                Spacer()
                Button(action: { /* Navigate to cart */ }) {
                    ZStack(alignment: .topTrailing) {
                        Image(systemName: "cart")
                            .foregroundColor(.white)
                            .padding()
                            .background(Color.green)
                            .clipShape(Circle())
                            .scaleEffect(bounceScale)
                            .animation(.spring(), value: bounceScale)
                        
                        if totalItems > 0 {
                            Text("\(totalItems)")
                                .font(.caption)
                                .foregroundColor(.white)
                                .padding(6)
                                .background(Color.red)
                                .clipShape(Circle())
                                .offset(x: 10, y: -10)
                        }
                    }
                }
                .padding(.trailing, 20)
                .padding(.bottom, 100)
            }
        }
    }
    
    private var noInternetView: some View {
        ZStack {
            Color.green.opacity(0.1)
                .edgesIgnoringSafeArea(.all)
            
            VStack {
                // Placeholder for Lottie
                Image(systemName: "wifi.slash")
                    .resizable()
                    .frame(width: 200, height: 200)
                    .foregroundColor(.green)
                
                Text("No Internet Connection")
                    .font(.title)
                    .foregroundColor(.green)
                
                Text("Please check your internet connection and try again.")
                    .foregroundColor(.green.opacity(0.8))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
                
                Button(action: { fetchData() }) {
                    HStack {
                        Image(systemName: "arrow.clockwise")
                        Text("Retry")
                    }
                    .foregroundColor(.white)
                    .padding()
                    .background(Color.green)
                    .cornerRadius(12)
                }
            }
        }
    }
    
    private var totalItems: Int {
        cartItems.reduce(0) { $0 + $1.quantity }
    }
    
    private func fetchData() {
        isLoading = true
        hasError = false
        
        Task {
            do {
                // Fetch categories
                let categoriesURL = URL(string: "\(apiBaseURL)/home/categories/list?from=3&to=10")!
                let (categoriesData, _) = try await URLSession.shared.data(from: categoriesURL)
                categories = try JSONDecoder().decode([Category].self, from: categoriesData)
                
                // Fetch nearby products (placeholder)
                nearbyProducts = [
                    Product(id: "1", name: "Apple", thumbnail: "https://via.placeholder.com/150", pricing: Product.Pricing(mrp: 100), storeId: "store1", storeName: "Store1", storeLogo: nil),
                    Product(id: "2", name: "Banana", thumbnail: "https://via.placeholder.com/150", pricing: Product.Pricing(mrp: 50), storeId: "store1", storeName: "Store1", storeLogo: nil)
                ]
                
                isLoading = false
            } catch {
                hasError = true
                isLoading = false
            }
        }
    }
    
    private func addToCart(product: Product) {
        if let index = cartItems.firstIndex(where: { $0.id == product.id }) {
            cartItems[index].quantity += 1
        } else {
            let cartItem = CartItem(id: product.id, quantity: 1, product: product)
            cartItems.append(cartItem)
        }
        
        // Bounce animation
        withAnimation(.spring()) {
            bounceScale = 1.3
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            withAnimation(.spring()) {
                bounceScale = 1.0
            }
        }
        
        saveCart()
    }
    
    private func removeFromCart(productId: String) {
        if let index = cartItems.firstIndex(where: { $0.id == productId }) {
            if cartItems[index].quantity > 1 {
                cartItems[index].quantity -= 1
            } else {
                cartItems.remove(at: index)
            }
        }
        
        // Bounce animation
        withAnimation(.spring()) {
            bounceScale = 1.3
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            withAnimation(.spring()) {
                bounceScale = 1.0
            }
        }
        
        saveCart()
    }
    
    private func saveCart() {
        if let data = try? JSONEncoder().encode(cartItems) {
            UserDefaults.standard.set(data, forKey: "cart")
        }
    }
    
    private func loadCart() {
        if let data = UserDefaults.standard.data(forKey: "cart"),
           let items = try? JSONDecoder().decode([CartItem].self, from: data) {
            cartItems = items
        }
    }
}

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (1, 1, 1, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}

#Preview {
    HomeView()
}

