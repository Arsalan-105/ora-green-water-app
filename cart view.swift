import SwiftUI

struct cart_view: View {

    // MARK: - Colors

    private let oraBlue = Color(
        red: 0.02,
        green: 0.18,
        blue: 0.58
    )

    private let checkoutBlue = Color(
        red: 0.02,
        green: 0.47,
        blue: 0.96
    )

    private let pageBackground = Color(
        red: 0.91,
        green: 0.95,
        blue: 0.99
    )

    // MARK: - Back

    @Environment(\.dismiss) private var dismiss

    // MARK: - Cart Items

    @State private var cartItems: [CartItem] = [

        CartItem(
            imageName: "12l",
            name: "12 ltr Water Bottle",
            price: 190,
            oldPrice: 200,
            quantity: 1
        ),

        CartItem(
            imageName: "19l",
            name: "19 Liter Water Bottle",
            price: 250,
            oldPrice: nil,
            quantity: 1
        )
    ]

    // MARK: - Body

    var body: some View {

        VStack(spacing: 0) {

            // =====================================================
            // MARK: - TOP BAR
            // =====================================================

            HStack {

                // =================================================
                // MARK: - HAMBURGER MENU
                // =================================================

                NavigationLink {

                    side_menu_view(
                        isShowing: .constant(true),
                        selectedMenu: .constant("Cart"),
                        userName: "Shahbaz khan"
                    )

                } label: {

                    Image(
                        systemName: "line.3.horizontal"
                    )
                    .font(
                        .system(
                            size: 30,
                            weight: .medium
                        )
                    )
                    .foregroundColor(.white)
                }
                .frame(
                    width: 50,
                    alignment: .leading
                )

                Spacer()

                // =================================================
                // MARK: - LOGO + CART SCREEN
                // =================================================

                HStack(spacing: 8) {

                    Image("logo")
                        .resizable()
                        .scaledToFit()
                        .frame(
                            width: 45,
                            height: 45
                        )

                    Text("Cart Screen")
                        .font(
                            .system(
                                size: 22,
                                weight: .bold
                            )
                        )
                        .foregroundColor(.white)
                }

                Spacer()

                // =================================================
                // MARK: - CLOSE BUTTON
                // =================================================

                Button {

                    dismiss()

                } label: {

                    Image(
                        systemName: "xmark"
                    )
                    .font(
                        .system(
                            size: 28,
                            weight: .medium
                        )
                    )
                    .foregroundColor(.white)
                }
                .frame(
                    width: 50,
                    alignment: .trailing
                )
            }

            .padding(.top, 40)
            .padding(.horizontal, 22)
            .padding(.bottom, 12)
            .frame(height: 106)
            .background(oraBlue)

            // =====================================================
            // MARK: - CART CONTENT
            // =====================================================

            ScrollView(
                .vertical,
                showsIndicators: false
            ) {

                VStack(
                    alignment: .leading,
                    spacing: 0
                ) {

                    // =================================================
                    // MARK: - CART TITLE
                    // =================================================

                    Text("Cart")
                        .padding(.leading, 50)
                        .font(
                            .system(
                                size: 30,
                                weight: .bold
                            )
                        )
                        .foregroundColor(.black)
                        .padding(.bottom, 38)

                    // =================================================
                    // MARK: - CART PRODUCTS
                    // =================================================

                    VStack(spacing: 18) {

                        ForEach(cartItems) { item in

                            CartItemCard(
                                item: item,
                                oraBlue: oraBlue,

                                onMinus: {

                                    decreaseQuantity(item)
                                },

                                onPlus: {

                                    increaseQuantity(item)
                                },

                                onDelete: {

                                    deleteItem(item)
                                }
                            )
                        }
                    }
                    .padding(.horizontal, 10)

                    // =================================================
                    // MARK: - PROCEED TO CHECKOUT
                    // =================================================

                    NavigationLink {

                        checkout()

                    } label: {

                        Text("Proceed To Checkout")
                            .font(
                                .system(
                                    size: 20,
                                    weight: .bold
                                )
                            )
                            .foregroundColor(.white)
                            .frame(
                                maxWidth: .infinity
                            )
                            .frame(height: 64)
                            .background(checkoutBlue)
                            .clipShape(Capsule())
                            .shadow(
                                color: checkoutBlue.opacity(0.25),
                                radius: 8,
                                x: 0,
                                y: 4
                            )
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 34)

                    Spacer(minLength: 50)
                }
                .padding(.horizontal, 50)
                .padding(.top, 36)
                .padding(.bottom, 30)
            }
            .background(pageBackground)
        }

        .ignoresSafeArea(
            .container,
            edges: .top
        )

        .navigationBarBackButtonHidden(true)

        .navigationBarHidden(true)
    }

    // =============================================================
    // MARK: - QUANTITY FUNCTIONS
    // =============================================================

    private func decreaseQuantity(
        _ item: CartItem
    ) {

        guard let index = cartItems.firstIndex(
            where: {
                $0.id == item.id
            }
        ) else {
            return
        }

        if cartItems[index].quantity > 1 {

            cartItems[index].quantity -= 1
        }
    }

    private func increaseQuantity(
        _ item: CartItem
    ) {

        guard let index = cartItems.firstIndex(
            where: {
                $0.id == item.id
            }
        ) else {
            return
        }

        cartItems[index].quantity += 1
    }

    private func deleteItem(
        _ item: CartItem
    ) {

        cartItems.removeAll {

            $0.id == item.id
        }
    }
}

// =============================================================
// MARK: - CART ITEM MODEL
// =============================================================

struct CartItem: Identifiable {

    let id = UUID()

    let imageName: String
    let name: String
    let price: Int
    let oldPrice: Int?

    var quantity: Int
}

// =============================================================
// MARK: - CART ITEM CARD
// =============================================================

struct CartItemCard: View {

    let item: CartItem
    let oraBlue: Color

    let onMinus: () -> Void
    let onPlus: () -> Void
    let onDelete: () -> Void

    var body: some View {

        HStack(spacing: 14) {

            // =================================================
            // MARK: - PRODUCT IMAGE
            // =================================================

            Image(item.imageName)
                .resizable()
                .scaledToFit()
                .frame(
                    width: 165,
                    height: 145
                )

            // =================================================
            // MARK: - PRODUCT INFORMATION
            // =================================================

            VStack(
                alignment: .leading,
                spacing: 8
            ) {

                // Product Name

                Text(item.name)
                    .font(
                        .system(
                            size: 21,
                            weight: .bold
                        )
                    )
                    .foregroundColor(.black)
                    .lineLimit(1)
                    .minimumScaleFactor(0.75)

                // =================================================
                // MARK: - PRICE
                // =================================================

                HStack(spacing: 7) {

                    Text("Rs \(item.price)")
                        .font(
                            .system(
                                size: 20,
                                weight: .bold
                            )
                        )
                        .foregroundColor(.black)

                    if let oldPrice = item.oldPrice {

                        Text("Rs \(oldPrice)")
                            .font(
                                .system(size: 15)
                            )
                            .foregroundColor(.gray)
                            .strikethrough()
                    }
                }

                // =================================================
                // MARK: - QUANTITY
                // =================================================

                HStack(spacing: 20) {

                    // Minus

                    Button {

                        onMinus()

                    } label: {

                        Text("−")
                            .font(
                                .system(
                                    size: 25,
                                    weight: .bold
                                )
                            )
                            .foregroundColor(.white)
                            .frame(
                                width: 56,
                                height: 56
                            )
                            .background(oraBlue)
                            .clipShape(
                                RoundedRectangle(
                                    cornerRadius: 10
                                )
                            )
                    }

                    // Quantity

                    Text("\(item.quantity)")
                        .font(
                            .system(
                                size: 20,
                                weight: .medium
                            )
                        )
                        .foregroundColor(.black)
                        .frame(width: 20)

                    // Plus

                    Button {

                        onPlus()

                    } label: {

                        Text("+")
                            .font(
                                .system(
                                    size: 25,
                                    weight: .bold
                                )
                            )
                            .foregroundColor(.white)
                            .frame(
                                width: 56,
                                height: 56
                            )
                            .background(oraBlue)
                            .clipShape(
                                RoundedRectangle(
                                    cornerRadius: 10
                                )
                            )
                    }
                }
            }

            Spacer(minLength: 0)

            // =================================================
            // MARK: - DELETE BUTTON
            // =================================================

            VStack {

                Button {

                    onDelete()

                } label: {

                    Image(
                        systemName: "trash"
                    )
                    .font(
                        .system(
                            size: 25,
                            weight: .medium
                        )
                    )
                    .foregroundColor(.red)
                    .padding(.trailing, 30)
                }

                Spacer()
            }
            .padding(.top, 10)
        }

        .frame(
            width: 370,
            height: 205
        )

        .background(Color.white)

        .clipShape(
            RoundedRectangle(
                cornerRadius: 18
            )
        )
    }
}

// =============================================================
// MARK: - PREVIEW
// =============================================================

struct cart_view_Previews: PreviewProvider {

    static var previews: some View {

        NavigationStack {

            cart_view()
        }
    }
}
