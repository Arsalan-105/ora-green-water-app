//
//  product detail.swift
//  Ora Green
//
//  Created by MV on 27/08/2026.
//

import SwiftUI

struct product_detail: View {
    
    // MARK: - State
    
    @State private var quantity = 1
    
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
    @Environment(\.dismiss) private var dismiss

    // MARK: - Body
    
    var body: some View {
        
        VStack(spacing: 0) {
            
            // =====================================================
            // MARK: - TOP BAR
            // =====================================================
            
            HStack {
                
                // MARK: Hamburger
                
                Button {
                    // Open menu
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
                
                
                // MARK: Logo + Product
                
                HStack(spacing: 8) {
                    
                    Image("logo")
                        .resizable()
                        .scaledToFit()
                        .frame(
                            width: 45,
                            height: 45
                        )
                    
                    Text("Product")
                        .font(
                            .system(
                                size: 22,
                                weight: .bold
                            )
                        )
                        .foregroundColor(.white)
                }
                
                
                Spacer()
                
                
                // MARK: Close
                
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
            .padding(.vertical, 12)
            .frame(height: 106)
            .background(oraBlue)
            
            
            // =====================================================
            // MARK: - MAIN CONTENT
            // =====================================================
            
            ScrollView(
                .vertical,
                showsIndicators: false
            ) {
                
                VStack(spacing: 20) {
                    
                    // =================================================
                    // MARK: - PRODUCT CARD
                    // =================================================
                    
                    VStack(
                        alignment: .leading,
                        spacing: 0
                    ) {
                        
                        // MARK: Product Image
                        
                        Image("12l")
                            .resizable()
                            .scaledToFit()
                            .frame(
                                maxWidth: .infinity
                            )
                            .frame(height: 500)
                            .padding(.horizontal, 25)
                            .padding(.top, 10)
                        
                        
                        // MARK: Product Information
                        
                        VStack(
                            alignment: .leading,
                            spacing: 10
                        ) {
                            
                            // Product Name
                            
                            Text("12 ltr Water Bottle")
                                .font(
                                    .system(
                                        size: 30,
                                        weight: .bold
                                    )
                                )
                                .foregroundColor(.black)
                            
                            
                            // Quantity
                            
                            Text("Quantity: \(quantity)")
                                .font(
                                    .system(size: 18)
                                )
                                .foregroundColor(.gray)
                            
                            
                            // MARK: Price
                            
                            HStack(spacing: 10) {
                                
                                Text("Rs 190")
                                    .font(
                                        .system(
                                            size: 25,
                                            weight: .bold
                                        )
                                    )
                                    .foregroundColor(oraBlue)
                                
                                
                                Text("Rs 200")
                                    .font(
                                        .system(size: 19)
                                    )
                                    .foregroundColor(.gray)
                                    .strikethrough()
                            }
                            
                            
                            // MARK: Description
                            
                            Text(
                                """
                                Experience unparalleled hydration with the ORA Green 12-Liter Mineral Water Bottle, your ultimate solution for pure, refreshing water on demand. Whether you’re hosting an event, stocking up for your household, or planning a long trip, this large-capacity bottle ensures you never run out of clean, mineral-rich water.
                                """
                            )
                            .font(
                                .system(
                                    size: 19,
                                    weight: .regular
                                )
                            )
                            .foregroundColor(.gray)
                            .lineSpacing(8)
                            .padding(.top, 75)
                        }
                        .padding(.horizontal, 32)
                        .padding(.bottom, 35)
                    }
                    .background(Color.white)
                    .clipShape(
                        RoundedRectangle(
                            cornerRadius: 25
                        )
                    )
                    .padding(.horizontal, 16)
                    
                    
                    // =================================================
                    // MARK: - ADD TO CART BUTTON
                    // =================================================
                    
                    Button {
                        // Add product to cart
                    } label: {
                        
                        Text("Add To Cart")
                            .font(
                                .system(
                                    size: 22,
                                    weight: .bold
                                )
                            )
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 64)
                            .background(oraBlue)
                            .clipShape(Capsule())
                            .shadow(
                                color: oraBlue.opacity(0.25),
                                radius: 8,
                                x: 0,
                                y: 4
                            )
                    }
                    .padding(.horizontal, 28)
                    
                    
                    Spacer(minLength: 30)
                }
                .padding(.top, 20)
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
// MARK: - PREVIEW
// =============================================================

struct product_detail_Previews: PreviewProvider {
    
    static var previews: some View {
        NavigationStack {
            product_detail()
        }
    }
}
