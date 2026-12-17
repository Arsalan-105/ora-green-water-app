//
//  ContentView.swift
//  Ora Green
//
//  Created by MV on 02/09/2026.
//

import SwiftUI

struct ContentView: View {
    
    // MARK: - State
    
    @State private var quantity = 1
    @State private var cartCount = 0
    
    // Side Menu
    @State private var isShowingSideMenu = false
    @State private var selectedMenu = "Home"
    
    // MARK: - Colors
    
    private let oraBlue = Color(
        red: 0.02,
        green: 0.18,
        blue: 0.58
    )
    
    private let pageBackground = Color(
        red: 0.91,
        green: 0.95,
        blue: 0.99
    )
    
    // MARK: - Body
    
    var body: some View {
        
        NavigationStack {
            
            ZStack(alignment: .leading) {
                
                // =====================================================
                // MARK: - MAIN CONTENT
                // =====================================================
                
                VStack(spacing: 0) {
                    
                    // MARK: - Top Bar
                    
                    // MARK: - Top Bar

                    top_bar(
                        isShowingSideMenu: $isShowingSideMenu,
                        cartCount: $cartCount
                    )
                    
                    
                    // MARK: - Main Vertical Scroll View
                    
                    ScrollView(
                        .vertical,
                        showsIndicators: false
                    ) {
                        
                        VStack(
                            alignment: .leading,
                            spacing: 28
                        ) {
                            
                            // =================================================
                            // MARK: - DISCOUNTED PRODUCTS
                            // =================================================
                            
                            VStack(
                                alignment: .leading,
                                spacing: 14
                            ) {
                                
                                Text("Discounted Products")
                                    .font(
                                        .system(
                                            size: 25,
                                            weight: .bold
                                        )
                                    )
                                    .foregroundColor(.black)
                                
                                
                                // MARK: - Horizontal Scroll
                                
                                ScrollView(
                                    .horizontal,
                                    showsIndicators: false
                                ) {
                                    
                                    HStack(spacing: 16) {
                                        
                                        // 12 Liter Discounted Product
                                        DiscountedProductCard(
                                            quantity: $quantity,
                                            onAddToCart: {
                                                cartCount += quantity
                                            },
                                            oraBlue: oraBlue
                                        )
                                        .frame(width: 340)
                                        
                                        
                                        // Second Discounted Product
                                        DiscountedProductCard(
                                            quantity: $quantity,
                                            onAddToCart: {
                                                cartCount += quantity
                                            },
                                            oraBlue: oraBlue
                                        )
                                        .frame(width: 340)
                                        
                                        
                                        // Third Discounted Product
                                        DiscountedProductCard(
                                            quantity: $quantity,
                                            onAddToCart: {
                                                cartCount += quantity
                                            },
                                            oraBlue: oraBlue
                                        )
                                        .frame(width: 340)
                                    }
                                }
                            }
                            
                            
                            // =================================================
                            // MARK: - PRODUCTS
                            // =================================================
                            
                            VStack(
                                alignment: .leading,
                                spacing: 14
                            ) {
                                
                                Text("Products")
                                    .font(
                                        .system(
                                            size: 25,
                                            weight: .bold
                                        )
                                    )
                                    .foregroundColor(.black)
                                
                                
                                // MARK: - Product Grid
                                
                                LazyVGrid(
                                    columns: [
                                        GridItem(
                                            .flexible(),
                                            spacing: 16
                                        ),
                                        
                                        GridItem(
                                            .flexible(),
                                            spacing: 16
                                        )
                                    ],
                                    spacing: 18
                                ) {
                                    
                                    // 19 Liter Water Bottle
                                    ProductCard(
                                        imageName: "19l",
                                        price: "Rs 250",
                                        oldPrice: nil,
                                        title: "19 Liter Water Bottle",
                                        oraBlue: oraBlue
                                    ) {
                                        cartCount += 1
                                    }
                                    
                                    
                                    // 12 Liter Water Bottle
                                    ProductCard(
                                        imageName: "12l",
                                        price: "Rs 190",
                                        oldPrice: "Rs 200",
                                        title: "12 ltr Water Bottle",
                                        showDiscount: true,
                                        oraBlue: oraBlue
                                    ) {
                                        cartCount += 1
                                    }
                                }
                            }
                            
                            
                            Spacer(minLength: 20)
                        }
                        .padding(.horizontal, 18)
                        .padding(.top, 22)
                        .padding(.bottom, 30)
                    }
                    .background(pageBackground)
                }
                .ignoresSafeArea(
                    .container,
                    edges: .top
                )
                .navigationBarHidden(true)
                
                
                // =====================================================
                // MARK: - SIDE MENU
                // =====================================================
                
                if isShowingSideMenu {
                    
                    // MARK: - Dark Background
                    
                    Color.black
                        .opacity(0.45)
                        .ignoresSafeArea()
                        .onTapGesture {
                            
                            withAnimation(
                                .easeInOut(duration: 0.30)
                            ) {
                                isShowingSideMenu = false
                            }
                        }
                        .zIndex(1)
                    
                    
                    // MARK: - Side Menu
                    
                    side_menu_view(
                        isShowing: $isShowingSideMenu,
                        selectedMenu: $selectedMenu,
                        userName: "Shahbaz khan"
                    )
                    .frame(
                        width: UIScreen.main.bounds.width * 0.80
                    )
                    .frame(
                        maxHeight: .infinity
                    )
                    .transition(
                        .move(edge: .leading)
                    )
                    .zIndex(2)
                }
            }
            .animation(
                .easeInOut(duration: 0.30),
                value: isShowingSideMenu
            )
        }
    }
}


// =============================================================
// MARK: - DISCOUNTED PRODUCT CARD
// =============================================================

struct DiscountedProductCard: View {
    
    @Binding var quantity: Int
    
    let onAddToCart: () -> Void
    let oraBlue: Color
    
    var body: some View {
        
        VStack(spacing: 0) {
            
            // MARK: - Discount Badge
            
            HStack {
                
                Text("DISCOUNT")
                    .font(
                        .system(
                            size: 12,
                            weight: .bold
                        )
                    )
                    .foregroundColor(.white)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 7)
                    .background(oraBlue)
                    .clipShape(Capsule())
                
                Spacer()
            }
            .padding(.horizontal, 16)
            .padding(.top, 15)
            
            
            // MARK: - Bottle Image
            
            NavigationLink {
                product_detail()
            } label: {
                
                Image("12l")
                    .resizable()
                    .scaledToFit()
                    .frame(height: 220)
                    .padding(.vertical, 10)
            }
            .buttonStyle(.plain)
            
            
            // MARK: - Product Details
            
            VStack(
                alignment: .leading,
                spacing: 10
            ) {
                
                Text("Ora Pure Water")
                    .font(
                        .system(
                            size: 21,
                            weight: .bold
                        )
                    )
                    .foregroundColor(.black)
                
                
                Text("12 Liter Bottle")
                    .font(.system(size: 15))
                    .foregroundColor(.gray)
                
                
                // MARK: - Price
                
                HStack(spacing: 10) {
                    
                    Text("Rs. 180")
                        .font(
                            .system(
                                size: 22,
                                weight: .bold
                            )
                        )
                        .foregroundColor(oraBlue)
                    
                    
                    Text("Rs. 220")
                        .font(.system(size: 14))
                        .foregroundColor(.gray)
                        .strikethrough()
                }
                
                
                Divider()
                    .padding(.vertical, 5)
                
                
                // MARK: - Quantity
                
                HStack {
                    
                    Text("Quantity")
                        .font(
                            .system(
                                size: 15,
                                weight: .medium
                            )
                        )
                        .foregroundColor(.black)
                    
                    Spacer()
                    
                    
                    HStack(spacing: 18) {
                        
                        // Minus
                        
                        Button {
                            
                            if quantity > 1 {
                                quantity -= 1
                            }
                            
                        } label: {
                            
                            Image(systemName: "minus")
                                .font(
                                    .system(
                                        size: 14,
                                        weight: .bold
                                    )
                                )
                                .foregroundColor(oraBlue)
                                .frame(
                                    width: 32,
                                    height: 32
                                )
                                .background(
                                    oraBlue.opacity(0.12)
                                )
                                .clipShape(Circle())
                        }
                        
                        
                        // Quantity
                        
                        Text("\(quantity)")
                            .font(
                                .system(
                                    size: 17,
                                    weight: .semibold
                                )
                            )
                            .frame(minWidth: 25)
                        
                        
                        // Plus
                        
                        Button {
                            quantity += 1
                        } label: {
                            
                            Image(systemName: "plus")
                                .font(
                                    .system(
                                        size: 14,
                                        weight: .bold
                                    )
                                )
                                .foregroundColor(.white)
                                .frame(
                                    width: 32,
                                    height: 32
                                )
                                .background(oraBlue)
                                .clipShape(Circle())
                        }
                    }
                }
                
                
                // MARK: - Add To Cart
                
                Button {
                    onAddToCart()
                } label: {
                    
                    HStack {
                        
                        Image(
                            systemName: "cart.badge.plus"
                        )
                        
                        Text("Add to Cart")
                            .font(
                                .system(
                                    size: 16,
                                    weight: .semibold
                                )
                            )
                    }
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 52)
                    .background(oraBlue)
                    .clipShape(
                        RoundedRectangle(
                            cornerRadius: 14
                        )
                    )
                }
                .padding(.top, 8)
            }
            .padding(16)
        }
        .background(Color.white)
        .clipShape(
            RoundedRectangle(
                cornerRadius: 20
            )
        )
        .shadow(
            color: Color.black.opacity(0.08),
            radius: 10,
            x: 0,
            y: 4
        )
    }
}


// =============================================================
// MARK: - NORMAL PRODUCT CARD
// =============================================================

struct ProductCard: View {
    
    let imageName: String
    let price: String
    let oldPrice: String?
    let title: String
    
    var showDiscount: Bool = false
    
    let oraBlue: Color
    let onAddToCart: () -> Void
    
    var body: some View {
        
        VStack(spacing: 0) {
            
            // MARK: - Image Section
            
            ZStack(alignment: .topLeading) {
                
                Color.white
                
                
                // MARK: - Discount Badge
                
                if showDiscount {
                    
                    Text("-5.0%")
                        .font(
                            .system(
                                size: 14,
                                weight: .bold
                            )
                        )
                        .foregroundColor(.white)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 7)
                        .background(
                            Color.cyan
                                .clipShape(
                                    RoundedRectangle(
                                        cornerRadius: 9
                                    )
                                )
                        )
                        .padding(.top, 12)
                        .padding(.leading, 12)
                }
                
                
                // MARK: - Product Image
                NavigationLink {
                    simple_product_detail()
                } label: {
                    Image(imageName)
                        .resizable()
                        .scaledToFit()
                        .frame(height: 180)
                        .frame(maxWidth: .infinity)
                        .padding(.top, 5)
                }
            }
            .frame(height: 205)
            
            
            Divider()
            
            
            // MARK: - Product Details
            
            VStack(
                alignment: .leading,
                spacing: 10
            ) {
                
                // MARK: - Price
                
                HStack(spacing: 6) {
                    
                    Text(price)
                        .font(
                            .system(
                                size: 21,
                                weight: .bold
                            )
                        )
                        .foregroundColor(.black)
                    
                    
                    if let oldPrice = oldPrice {
                        
                        Text(oldPrice)
                            .font(.system(size: 14))
                            .foregroundColor(.gray)
                            .strikethrough()
                    }
                }
                
                
                Divider()
                
                
                // MARK: - Product Name
                
                Text(title)
                    .font(
                        .system(
                            size: 17,
                            weight: .bold
                        )
                    )
                    .foregroundColor(.black)
                    .lineLimit(2)
                    .minimumScaleFactor(0.8)
                
                
                // MARK: - Quantity
                
                Text("Quantity: 1")
                    .font(.system(size: 15))
                    .foregroundColor(.gray)
                
                
                // MARK: - Add To Cart
                
                Button {
                    onAddToCart()
                } label: {
                    
                    Text("Add To Cart")
                        .font(
                            .system(
                                size: 15,
                                weight: .bold
                            )
                        )
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 45)
                        .background(oraBlue)
                        .clipShape(
                            RoundedRectangle(
                                cornerRadius: 9
                            )
                        )
                }
            }
            .padding(12)
        }
        .background(Color.white)
        .clipShape(
            RoundedRectangle(
                cornerRadius: 15
            )
        )
        .shadow(
            color: Color.black.opacity(0.06),
            radius: 4,
            x: 0,
            y: 2
        )
    }
}


// =============================================================
// MARK: - PREVIEW
// =============================================================

struct ContentView_Previews: PreviewProvider {
    
    static var previews: some View {
        
        ContentView()
    }
}
