
//
//  side_menu_view.swift
//  Ora Green
//
//  Updated: Address navigation
//

import SwiftUI

struct side_menu_view: View {

    // MARK: - Bindings

    @Binding var isShowing: Bool
    @Binding var selectedMenu: String

    // MARK: - User

    var userName: String = "Shahbaz khan"

    // MARK: - Environment

    @Environment(\.dismiss) private var dismiss

    // MARK: - Colors

    private let oraBlue = Color(
        red: 0.02,
        green: 0.18,
        blue: 0.58
    )

    private let oraCyan = Color(
        red: 0.02,
        green: 0.75,
        blue: 0.90
    )

    private let lightCyan = Color(
        red: 0.88,
        green: 0.97,
        blue: 0.99
    )

    private let pageBackground = Color(
        red: 0.95,
        green: 0.98,
        blue: 1.00
    )

    // MARK: - Menu Items

    private let menuItems: [(title: String, icon: String)] = [
        ("Home", "house.fill"),
        ("Cart", "cart.fill"),
        ("Address", "mappin.and.ellipse"),
        ("Profile", "person.fill"),
        ("Settings", "gearshape.fill")
    ]
    // MARK: - Body

    var body: some View {
        ZStack {
            pageBackground
                .ignoresSafeArea()

            VStack(spacing: 0) {

                // MARK: Header

                VStack(spacing: 0) {

                    HStack {
                        Image("logo")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 62, height: 62)
//                            .background(Color.white)
//                            .clipShape(Circle())

                        Spacer()

                        Button {
                            isShowing = false
                            dismiss()
                        } label: {
                            Image(systemName: "xmark")
                                .font(.system(size: 22, weight: .bold))
                                .foregroundColor(.white)
                                .frame(width: 42, height: 42)
                                .background(Color.white.opacity(0.15))
                                .clipShape(Circle())
                        }
                    }
                    .padding(.horizontal, 22)
                    .padding(.top, 20)

                    VStack(alignment: .leading, spacing: 5) {
                        Text("Welcome")
                            .font(.system(size: 15, weight: .medium))
                            .foregroundColor(.white.opacity(0.85))

                        Text(userName)
                            .font(.system(size: 23, weight: .bold))
                            .foregroundColor(.white)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 22)
                    .padding(.top, 15)
                    .padding(.bottom, 25)
                }
                .background(
                    LinearGradient(
                        colors: [oraBlue, oraCyan],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )

                // MARK: Menu

                ScrollView(.vertical, showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 10) {

                        Text("MENU")
                            .font(.system(size: 13, weight: .bold))
                            .foregroundColor(.gray)
                            .padding(.horizontal, 22)
                            .padding(.top, 25)

                        ForEach(menuItems, id: \.title) { item in
                            menuButton(
                                title: item.title,
                                icon: item.icon
                            )
                        }

                        Divider()
                            .padding(.horizontal, 22)
                            .padding(.vertical, 15)

                        // MARK: Logout

                        Button {
                            isShowing = false
                            dismiss()
                        } label: {
                            HStack(spacing: 15) {
                                Image(
                                    systemName: "rectangle.portrait.and.arrow.right"
                                )
                                .font(.system(size: 20, weight: .medium))
                                .frame(width: 28)

                                Text("Logout")
                                    .font(.system(size: 17, weight: .semibold))

                                Spacer()
                            }
                            .foregroundColor(.red)
                            .padding(.horizontal, 22)
                            .frame(height: 54)
                        }
                        .buttonStyle(.plain)
                    }
                    .padding(.bottom, 30)
                }

                Spacer(minLength: 0)

                // MARK: Footer

                VStack(spacing: 4) {
                    Text("Ora Green")
                        .font(.system(size: 16, weight: .bold))
                        .foregroundColor(oraBlue)

                    Text("Live naturally. Choose green.")
                        .font(.system(size: 12))
                        .foregroundColor(.gray)
                }
                .padding(.vertical, 15)
            }
        }
        .navigationBarBackButtonHidden(true)
        .navigationBarHidden(true)
    }

 
   
    @ViewBuilder
    private func menuButton(
        title: String,
        icon: String
    ) -> some View {

        let isSelected = selectedMenu == title

        if title == "Address" {

            NavigationLink(
                destination: address_view()
                    .navigationBarBackButtonHidden(true)
            ) {
                menuRow(
                    title: title,
                    icon: icon,
                    isSelected: isSelected
                )
            }
            .simultaneousGesture(
                TapGesture().onEnded {
                    selectedMenu = title
                }
            )
            .buttonStyle(.plain)

        } else if title == "Cart" {

            NavigationLink(
                destination: cart_view()
                    .navigationBarBackButtonHidden(true)
            ) {
                menuRow(
                    title: title,
                    icon: icon,
                    isSelected: isSelected
                )
            }
            .simultaneousGesture(
                TapGesture().onEnded {
                    selectedMenu = title
                }
            )
            .buttonStyle(.plain)

        } else if title == "Profile" {

            NavigationLink(
                destination: profile_view()
                    .navigationBarBackButtonHidden(true)
            ) {
                menuRow(
                    title: title,
                    icon: icon,
                    isSelected: isSelected
                )
            }
            .simultaneousGesture(
                TapGesture().onEnded {
                    selectedMenu = title
                }
            )
            .buttonStyle(.plain)

        } else {

            Button {
                selectedMenu = title
            } label: {
                menuRow(
                    title: title,
                    icon: icon,
                    isSelected: isSelected
                )
            }
            .buttonStyle(.plain)
        }
    }

    // MARK: - Menu Row Design

    private func menuRow(
        title: String,
        icon: String,
        isSelected: Bool
    ) -> some View {

        HStack(spacing: 15) {
            Image(systemName: icon)
                .font(.system(size: 20, weight: .medium))
                .frame(width: 28)

            Text(title)
                .font(.system(size: 17, weight: .semibold))

            Spacer()

            if isSelected {
                Image(systemName: "chevron.right")
                    .font(.system(size: 13, weight: .bold))
            }
        }
        .foregroundColor(
            isSelected ? oraBlue : Color.black.opacity(0.75)
        )
        .padding(.horizontal, 22)
        .frame(height: 56)
        .background(isSelected ? lightCyan : Color.clear)
        .clipShape(RoundedRectangle(cornerRadius: 14))
        .padding(.horizontal, 10)
        .contentShape(Rectangle())
    }
}

// MARK: - Preview

struct side_menu_view_Previews: PreviewProvider {
    static var previews: some View {
        NavigationStack {
            side_menu_view(
                isShowing: .constant(true),
                selectedMenu: .constant("Address"),
                userName: "Shahbaz khan"
            )
        }
    }
}
