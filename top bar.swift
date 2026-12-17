//
//  top bar.swift
//  Ora Green
//
//  Created by MV on 26/08/2026.
//

import SwiftUI

struct top_bar: View {
    
    // MARK: - Bindings
    
    @Binding var isShowingSideMenu: Bool
    @Binding var cartCount: Int
    
    // MARK: - State
    
    @State private var quantity = 1
    
    // MARK: - Colors
    
    private let oraBlue = Color(
        red: 0.02,
        green: 0.18,
        blue: 0.58
    )
    
    var body: some View {
        
        HStack {
            
            // MARK: - Hamburger Menu
            
            Button {
                
                withAnimation(.easeInOut(duration: 0.30)) {
                    isShowingSideMenu = true
                }
                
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
                alignment: .trailing
            )
            
            
            Spacer()
            
            
            // MARK: - Center Logo + Home
            
            HStack(spacing: 8) {
                
                Image("logo")
                    .resizable()
                    .scaledToFit()
                    .frame(
                        width: 45,
                        height: 45
                    )
                
                Text("Home")
                    .font(
                        .system(
                            size: 22,
                            weight: .bold
                        )
                    )
                    .foregroundColor(.white)
            }
            
            
            Spacer()
            
            
            // MARK: - Cart
            
            NavigationLink {
                
                cart_view()
                
            } label: {
                
                ZStack(alignment: .topTrailing) {
                    
                    Image(systemName: "cart")
                        .font(
                            .system(
                                size: 32,
                                weight: .medium
                            )
                        )
                        .foregroundColor(.white)
                    
                    
                    // MARK: - Cart Notification
                    
                    if cartCount > 0 {
                        
                        Text("\(cartCount)")
                            .font(
                                .system(
                                    size: 11,
                                    weight: .bold
                                )
                            )
                            .foregroundColor(.white)
                            .frame(
                                width: 20,
                                height: 20
                            )
                            .background(Color.red)
                            .clipShape(Circle())
                            .offset(
                                x: 8,
                                y: -8
                            )
                            .transition(
                                .scale.combined(
                                    with: .opacity
                                )
                            )
                    }
                }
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
    }
}


// MARK: - Preview

struct top_bar_Previews: PreviewProvider {
    
    static var previews: some View {
        
        NavigationStack {
            
            top_bar(
                isShowingSideMenu: .constant(false),
                cartCount: .constant(0)
            )
        }
    }
}
