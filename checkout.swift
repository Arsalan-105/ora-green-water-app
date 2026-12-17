//
//  checkout.swift
//  Ora Green
//
//  Created by MV on 28/08/2026.
//

import SwiftUI

struct checkout: View {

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

    // MARK: - Dismiss

    @Environment(\.dismiss) private var dismiss

    // MARK: - Body

    var body: some View {

        VStack(spacing: 0) {

            // =====================================================
            // MARK: - TOP BAR
            // =====================================================

            HStack {

                // Hamburger Button
                NavigationLink {
                    side_menu_view(
                        isShowing: .constant(true),
                        selectedMenu: .constant("Address"),
                        userName: "Shahbaz khan"
                    )
                } label: {
                    Image(systemName: "line.3.horizontal")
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

                // Logo + Checkout
                HStack(spacing: 8) {

                    Image("logo")
                        .resizable()
                        .scaledToFit()
                        .frame(
                            width: 45,
                            height: 45
                        )

                    Text("Checkout")
                        .font(
                            .system(
                                size: 22,
                                weight: .bold
                            )
                        )
                        .foregroundColor(.white)
                }

                Spacer()

                // Close Button
                Button {
                    dismiss()
                } label: {

                    Image(systemName: "xmark")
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
            // MARK: - MAIN CONTENT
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
                    // MARK: - CHECKOUT TITLE
                    // =================================================

                    Text("Checkout")
                        .font(
                            .system(
                                size: 30,
                                weight: .bold
                            )
                        )
                        .foregroundColor(.black)
                        .padding(.bottom, 44)

                    // =================================================
                    // MARK: - ITEMS TITLE
                    // =================================================

                    Text("Items")
                        .font(
                            .system(
                                size: 24,
                                weight: .bold
                            )
                        )
                        .foregroundColor(.black)
                        .padding(.bottom, 14)

                    // =================================================
                    // MARK: - ITEM 1
                    // =================================================

                    CheckoutItemCard(
                        imageName: "12l",
                        name: "12 ltr Water Bottle",
                        price: 190,
                        oldPrice: 200,
                        quantity: 1
                    )

                    // =================================================
                    // MARK: - ITEM 2
                    // =================================================

                    CheckoutItemCard(
                        imageName: "19l",
                        name: "19 Liter Water Bottle",
                        price: 250,
                        oldPrice: nil,
                        quantity: 1
                    )
                    .padding(.top, 18)

                    // =================================================
                    // MARK: - DELIVERY ADDRESS
                    // =================================================

                    Text("Delivery Address")
                        .font(
                            .system(
                                size: 24,
                                weight: .bold
                            )
                        )
                        .foregroundColor(.black)
                        .padding(.top, 38)
                        .padding(.bottom, 14)

                    DeliveryAddressCard()

                    // =================================================
                    // MARK: - PAYMENT SUMMARY
                    // =================================================

                    Text("Payment Summary")
                        .font(
                            .system(
                                size: 24,
                                weight: .bold
                            )
                        )
                        .foregroundColor(.black)
                        .padding(.top, 38)
                        .padding(.bottom, 14)

                    PaymentSummaryCard()

                    // =================================================
                    // MARK: - PLACE ORDER
                    // =================================================

                    Button {

                        // Place order action

                    } label: {

                        Text("Place Order")
                            .font(
                                .system(
                                    size: 20,
                                    weight: .bold
                                )
                            )
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 60)
                            .background(oraBlue)
                            .clipShape(
                                RoundedRectangle(
                                    cornerRadius: 15
                                )
                            )
                    }
                    .padding(.top, 24)

                    Spacer(minLength: 30)
                }
                .padding(.horizontal, 26)
                .padding(.top, 28)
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
}


// =============================================================
// MARK: - CHECKOUT ITEM CARD
// =============================================================

struct CheckoutItemCard: View {

    let imageName: String
    let name: String
    let price: Int
    let oldPrice: Int?
    let quantity: Int

    var body: some View {

        HStack(spacing: 18) {

            // =================================================
            // MARK: - PRODUCT IMAGE
            // =================================================

            Image(imageName)
                .resizable()
                .scaledToFit()
                .frame(
                    width: 125,
                    height: 125
                )

            // =================================================
            // MARK: - PRODUCT DETAILS
            // =================================================

            VStack(
                alignment: .leading,
                spacing: 8
            ) {

                Text(name)
                    .font(
                        .system(
                            size: 20,
                            weight: .bold
                        )
                    )
                    .foregroundColor(.black)
                    .lineLimit(1)
                    .minimumScaleFactor(0.75)

                // Price
                HStack(spacing: 8) {

                    Text("Rs-\(price)")
                        .font(
                            .system(
                                size: 18,
                                weight: .bold
                            )
                        )
                        .foregroundColor(.black)

                    if let oldPrice = oldPrice {

                        Text("Rs \(oldPrice)")
                            .font(
                                .system(size: 15)
                            )
                            .foregroundColor(.gray)
                            .strikethrough()
                    }
                }

                Text("Quantity: \(quantity)")
                    .font(
                        .system(
                            size: 17,
                            weight: .bold
                        )
                    )
                    .foregroundColor(.black)
            }

            Spacer(minLength: 0)
        }
        .padding(.horizontal, 18)
        .frame(maxWidth: .infinity)
        .frame(height: 168)
        .background(Color.white)
        .clipShape(
            RoundedRectangle(
                cornerRadius: 16
            )
        )
    }
}


// =============================================================
// MARK: - DELIVERY ADDRESS CARD
// =============================================================

struct DeliveryAddressCard: View {

    // MARK: - Colors

    private let oraBlue = Color(
        red: 0.02,
        green: 0.18,
        blue: 0.58
    )

    var body: some View {

        VStack(
            alignment: .leading,
            spacing: 7
        ) {

            // =================================================
            // MARK: - NAME
            // =================================================

            Text("John Wick (Work)")
                .font(
                    .system(
                        size: 19,
                        weight: .bold
                    )
                )
                .foregroundColor(.black)

            // =================================================
            // MARK: - STREET
            // =================================================

            Text("E-11 street 23 shop 45")
                .font(
                    .system(size: 17)
                )
                .foregroundColor(.gray)

            // =================================================
            // MARK: - FULL ADDRESS
            // =================================================

            Text(
                "Apt 1, Line 23, Islamabad, Islamabad, Pakistan"
            )
            .font(
                .system(size: 17)
            )
            .foregroundColor(.gray)
            .lineLimit(2)

            // =================================================
            // MARK: - CHANGE ADDRESS
            // =================================================

            NavigationLink {
                change_address()
            } label: {

                Text("Change Address")
                    .font(
                        .system(
                            size: 17,
                            weight: .semibold
                        )
                    )
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 40)
                    .background(oraBlue)
                    .clipShape(
                        RoundedRectangle(
                            cornerRadius: 15
                        )
                    )
            }
            .padding(.top, 3)
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 20)
        .frame(
            maxWidth: .infinity,
            alignment: .leading
        )
        .background(Color.white)
        .clipShape(
            RoundedRectangle(
                cornerRadius: 16
            )
        )
    }
}


// =============================================================
// MARK: - PAYMENT SUMMARY CARD
// =============================================================

struct PaymentSummaryCard: View {

    // MARK: - Colors

    private let oraBlue = Color(
        red: 0.02,
        green: 0.18,
        blue: 0.58
    )

    var body: some View {

        VStack(spacing: 0) {

            // =================================================
            // MARK: - SUBTOTAL
            // =================================================

            HStack {

                Text("Subtotal")
                    .font(
                        .system(size: 18)
                    )
                    .foregroundColor(.black)

                Spacer()

                Text("Rs 440")
                    .font(
                        .system(size: 18)
                    )
                    .foregroundColor(.black)
            }

            // =================================================
            // MARK: - DELIVERY FEE
            // =================================================

            HStack {

                Text("Delivery Fee")
                    .font(
                        .system(size: 18)
                    )
                    .foregroundColor(.black)

                Spacer()

                Text("Rs 200")
                    .font(
                        .system(size: 18)
                    )
                    .foregroundColor(.black)
            }
            .padding(.top, 12)

            Divider()
                .padding(.vertical, 14)

            // =================================================
            // MARK: - TOTAL
            // =================================================

            HStack {

                Text("Total")
                    .font(
                        .system(
                            size: 20,
                            weight: .bold
                        )
                    )
                    .foregroundColor(.black)

                Spacer()

                Text("Rs 640")
                    .font(
                        .system(
                            size: 20,
                            weight: .bold
                        )
                    )
                    .foregroundColor(oraBlue)
            }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 20)
        .frame(maxWidth: .infinity)
        .background(Color.white)
        .clipShape(
            RoundedRectangle(
                cornerRadius: 16
            )
        )
    }
}


// =============================================================
// MARK: - PREVIEW
// =============================================================

struct checkout_Previews: PreviewProvider {

    static var previews: some View {

        NavigationStack {
            checkout()
        }
    }
}
