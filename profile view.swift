//
//  profile view.swift
//  Ora Green
//
//  Created by MV on 04/09/2026.
//

import SwiftUI

struct profile_view: View {
    
    // MARK: - Environment
    
    @Environment(\.dismiss)
    private var dismiss
    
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
    
    private let pageBackground = Color(
        red: 0.91,
        green: 0.95,
        blue: 0.99
    )
    
    // MARK: - Profile State
    
    @State private var fullName = "Shahbaz khan"
    @State private var phoneNumber = "03353636921"
    @State private var email = "shahbaz@example.com"
    
    @State private var showingEditProfile = false
    
    // MARK: - Body
    
    var body: some View {
        
        ZStack {
            
            pageBackground
                .ignoresSafeArea()
            
            ScrollView(
                showsIndicators: false
            ) {
                
                VStack(spacing: 18) {
                    
                    // MARK: Profile Header
                    
                    profileHeader
                    
                    // MARK: Personal Information
                    
                    personalInformationCard
                    
                    // MARK: Account Section
                    
                    accountSection
                    
                    // MARK: Preferences
                    
                    preferencesSection
                    
                    // MARK: App Information
                    
                    appInformationSection
                    
                    Spacer(minLength: 20)
                }
                .padding(.bottom, 30)
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar(.hidden, for: .navigationBar)
        .sheet(
            isPresented: $showingEditProfile
        ) {
            
            EditProfileView(
                fullName: $fullName,
                phoneNumber: $phoneNumber,
                email: $email
            )
        }
    }
    
    // MARK: - Profile Header
    
    private var profileHeader: some View {
        
        VStack(spacing: 0) {
            
            HStack {
                
                // MARK: Back Button
                
                Button {
                    
                    dismiss()
                    
                } label: {
                    
                    Image(
                        systemName: "chevron.left"
                    )
                    .font(
                        .system(
                            size: 20,
                            weight: .bold
                        )
                    )
                    .foregroundColor(oraBlue)
                    .frame(
                        width: 46,
                        height: 46
                    )
                    .background(Color.white)
                    .clipShape(Circle())
                }
                .buttonStyle(.plain)
                
                Spacer()
                
                Text("My Profile")
                    .font(
                        .system(
                            size: 22,
                            weight: .bold
                        )
                    )
                    .foregroundColor(.white)
                
                Spacer()
                
                // Balance the back button
                
                Color.clear
                    .frame(
                        width: 46,
                        height: 46
                    )
            }
            .padding(.horizontal, 20)
            .padding(.top, 16)
            
            // MARK: Avatar
            
            ZStack {
                
                Circle()
                    .fill(
                        Color.white.opacity(0.22)
                    )
                    .frame(
                        width: 104,
                        height: 104
                    )
                
                Circle()
                    .fill(oraCyan)
                    .frame(
                        width: 88,
                        height: 88
                    )
                
                Text(initials)
                    .font(
                        .system(
                            size: 34,
                            weight: .bold
                        )
                    )
                    .foregroundColor(.white)
            }
            .padding(.top, 22)
            
            Text(fullName)
                .font(
                    .system(
                        size: 25,
                        weight: .bold
                    )
                )
                .foregroundColor(.white)
                .padding(.top, 10)
            
            Text(phoneNumber)
                .font(
                    .system(
                        size: 15,
                        weight: .regular
                    )
                )
                .foregroundColor(
                    .white.opacity(0.78)
                )
                .padding(.top, 3)
            
            // MARK: Edit Button
            
            Button {
                
                showingEditProfile = true
                
            } label: {
                
                HStack(spacing: 8) {
                    
                    Image(
                        systemName: "pencil"
                    )
                    
                    Text("Edit Profile")
                }
                .font(
                    .system(
                        size: 15,
                        weight: .semibold
                    )
                )
                .foregroundColor(oraBlue)
                .padding(.horizontal, 18)
                .frame(height: 42)
                .background(Color.white)
                .cornerRadius(21)
            }
            .buttonStyle(.plain)
            .padding(.top, 14)
            .padding(.bottom, 24)
        }
        .frame(maxWidth: .infinity)
        .background(oraBlue)
    }
    
    // MARK: - Personal Information Card
    
    private var personalInformationCard: some View {
        
        VStack(
            alignment: .leading,
            spacing: 16
        ) {
            
            sectionTitle(
                title: "Personal Information",
                icon: "person.text.rectangle.fill"
            )
            
            profileInfoRow(
                icon: "person.fill",
                title: "Full Name",
                value: fullName
            )
            
            Divider()
            
            profileInfoRow(
                icon: "phone.fill",
                title: "Phone Number",
                value: phoneNumber
            )
            
            Divider()
            
            profileInfoRow(
                icon: "envelope.fill",
                title: "Email Address",
                value: email
            )
        }
        .padding(18)
        .background(Color.white)
        .cornerRadius(18)
        .shadow(
            color: Color.black.opacity(0.05),
            radius: 8,
            x: 0,
            y: 3
        )
        .padding(.horizontal, 18)
    }
    
    // MARK: - Account Section
    
    private var accountSection: some View {
        
        VStack(
            alignment: .leading,
            spacing: 12
        ) {
            
            sectionTitle(
                title: "My Account",
                icon: "person.crop.circle.fill"
            )
            
            profileActionRow(
                icon: "mappin.and.ellipse",
                title: "My Addresses",
                subtitle: "Manage your delivery addresses"
            ) {
                
                // Address navigation can be connected here
            }
            
            profileActionRow(
                icon: "bag.fill",
                title: "My Orders",
                subtitle: "View your previous orders"
            ) {
                
                // Orders navigation can be connected here
            }
            
            profileActionRow(
                icon: "creditcard.fill",
                title: "Payment Methods",
                subtitle: "Manage your payment methods"
            ) {
                
                // Payment navigation can be connected here
            }
        }
        .padding(18)
        .background(Color.white)
        .cornerRadius(18)
        .shadow(
            color: Color.black.opacity(0.05),
            radius: 8,
            x: 0,
            y: 3
        )
        .padding(.horizontal, 18)
    }
    
    // MARK: - Preferences Section
    
    private var preferencesSection: some View {
        
        VStack(
            alignment: .leading,
            spacing: 12
        ) {
            
            sectionTitle(
                title: "Preferences",
                icon: "slider.horizontal.3"
            )
            
            profileActionRow(
                icon: "bell.fill",
                title: "Notifications",
                subtitle: "Manage your notifications"
            ) {
                
            }
            
            profileActionRow(
                icon: "lock.fill",
                title: "Privacy & Security",
                subtitle: "Manage your account security"
            ) {
                
            }
            
            profileActionRow(
                icon: "questionmark.circle.fill",
                title: "Help & Support",
                subtitle: "Get help with Ora Green"
            ) {
                
            }
        }
        .padding(18)
        .background(Color.white)
        .cornerRadius(18)
        .shadow(
            color: Color.black.opacity(0.05),
            radius: 8,
            x: 0,
            y: 3
        )
        .padding(.horizontal, 18)
    }
    
    // MARK: - App Information
    
    private var appInformationSection: some View {
        
        VStack(
            alignment: .leading,
            spacing: 12
        ) {
            
            sectionTitle(
                title: "About Ora Green",
                icon: "leaf.fill"
            )
            
            profileActionRow(
                icon: "info.circle.fill",
                title: "About Us",
                subtitle: "Learn more about Ora Green"
            ) {
                
            }
            
            profileActionRow(
                icon: "doc.text.fill",
                title: "Terms & Conditions",
                subtitle: "Read our terms and conditions"
            ) {
                
            }
            
            profileActionRow(
                icon: "hand.raised.fill",
                title: "Privacy Policy",
                subtitle: "Read our privacy policy"
            ) {
                
            }
            
            HStack {
                
                Spacer()
                
                VStack(spacing: 4) {
                    
                    Image(
                        systemName: "leaf.circle.fill"
                    )
                    .font(
                        .system(
                            size: 35,
                            weight: .medium
                        )
                    )
                    .foregroundColor(oraCyan)
                    
                    Text("Ora Green")
                        .font(
                            .system(
                                size: 16,
                                weight: .bold
                            )
                        )
                        .foregroundColor(oraBlue)
                    
                    Text("Version 1.0.0")
                        .font(
                            .system(
                                size: 12,
                                weight: .regular
                            )
                        )
                        .foregroundColor(.gray)
                }
                
                Spacer()
            }
            .padding(.top, 8)
        }
        .padding(18)
        .background(Color.white)
        .cornerRadius(18)
        .shadow(
            color: Color.black.opacity(0.05),
            radius: 8,
            x: 0,
            y: 3
        )
        .padding(.horizontal, 18)
    }
    
    // MARK: - Section Title
    
    private func sectionTitle(
        title: String,
        icon: String
    ) -> some View {
        
        HStack(spacing: 9) {
            
            Image(systemName: icon)
                .font(
                    .system(
                        size: 18,
                        weight: .semibold
                    )
                )
                .foregroundColor(oraCyan)
            
            Text(title)
                .font(
                    .system(
                        size: 18,
                        weight: .bold
                    )
                )
                .foregroundColor(oraBlue)
            
            Spacer()
        }
    }
    
    // MARK: - Profile Info Row
    
    private func profileInfoRow(
        icon: String,
        title: String,
        value: String
    ) -> some View {
        
        HStack(spacing: 13) {
            
            ZStack {
                
                Circle()
                    .fill(
                        oraCyan.opacity(0.12)
                    )
                    .frame(
                        width: 42,
                        height: 42
                    )
                
                Image(systemName: icon)
                    .font(
                        .system(
                            size: 17,
                            weight: .medium
                        )
                    )
                    .foregroundColor(oraCyan)
            }
            
            VStack(
                alignment: .leading,
                spacing: 3
            ) {
                
                Text(title)
                    .font(
                        .system(
                            size: 12,
                            weight: .medium
                        )
                    )
                    .foregroundColor(.gray)
                
                Text(value)
                    .font(
                        .system(
                            size: 15,
                            weight: .semibold
                        )
                    )
                    .foregroundColor(oraBlue)
            }
            
            Spacer()
        }
    }
    
    // MARK: - Profile Action Row
    
    private func profileActionRow(
        icon: String,
        title: String,
        subtitle: String,
        action: @escaping () -> Void
    ) -> some View {
        
        Button {
            
            action()
            
        } label: {
            
            HStack(spacing: 13) {
                
                ZStack {
                    
                    Circle()
                        .fill(
                            oraCyan.opacity(0.12)
                        )
                        .frame(
                            width: 44,
                            height: 44
                        )
                    
                    Image(systemName: icon)
                        .font(
                            .system(
                                size: 18,
                                weight: .medium
                            )
                        )
                        .foregroundColor(oraCyan)
                }
                
                VStack(
                    alignment: .leading,
                    spacing: 3
                ) {
                    
                    Text(title)
                        .font(
                            .system(
                                size: 16,
                                weight: .semibold
                            )
                        )
                        .foregroundColor(oraBlue)
                    
                    Text(subtitle)
                        .font(
                            .system(
                                size: 12,
                                weight: .regular
                            )
                        )
                        .foregroundColor(.gray)
                        .lineLimit(1)
                }
                
                Spacer()
                
                Image(
                    systemName: "chevron.right"
                )
                .font(
                    .system(
                        size: 14,
                        weight: .semibold
                    )
                )
                .foregroundColor(
                    Color.gray.opacity(0.55)
                )
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
    
    // MARK: - Initials
    
    private var initials: String {
        
        let words = fullName
            .split(separator: " ")
            .map(String.init)
        
        if words.count >= 2 {
            
            return (
                String(words[0].prefix(1))
                +
                String(words[1].prefix(1))
            ).uppercased()
        }
        
        return String(
            fullName.prefix(1)
        ).uppercased()
    }
}

// MARK: - Edit Profile View

struct EditProfileView: View {
    
    // MARK: - Environment
    
    @Environment(\.dismiss)
    private var dismiss
    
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
    
    // MARK: - Bindings
    
    @Binding var fullName: String
    @Binding var phoneNumber: String
    @Binding var email: String
    
    // MARK: - Body
    
    var body: some View {
        
        NavigationStack {
            
            ZStack {
                
                Color(
                    red: 0.91,
                    green: 0.95,
                    blue: 0.99
                )
                .ignoresSafeArea()
                
                ScrollView {
                    
                    VStack(spacing: 20) {
                        
                        // MARK: Profile Image
                        
                        ZStack {
                            
                            Circle()
                                .fill(
                                    oraCyan.opacity(0.15)
                                )
                                .frame(
                                    width: 120,
                                    height: 120
                                )
                            
                            Circle()
                                .fill(oraCyan)
                                .frame(
                                    width: 100,
                                    height: 100
                                )
                            
                            Text(initials)
                                .font(
                                    .system(
                                        size: 36,
                                        weight: .bold
                                    )
                                )
                                .foregroundColor(.white)
                        }
                        .padding(.top, 15)
                        
                        // MARK: Personal Details
                        
                        VStack(
                            alignment: .leading,
                            spacing: 16
                        ) {
                            
                            editTextField(
                                title: "Full Name",
                                icon: "person.fill",
                                text: $fullName,
                                keyboardType: .default
                            )
                            
                            editTextField(
                                title: "Phone Number",
                                icon: "phone.fill",
                                text: $phoneNumber,
                                keyboardType: .phonePad
                            )
                            
                            editTextField(
                                title: "Email Address",
                                icon: "envelope.fill",
                                text: $email,
                                keyboardType: .emailAddress
                            )
                        }
                        .padding(18)
                        .background(Color.white)
                        .cornerRadius(18)
                        .padding(.horizontal, 18)
                        
                        // MARK: Save Button
                        
                        Button {
                            
                            dismiss()
                            
                        } label: {
                            
                            HStack(spacing: 9) {
                                
                                Image(
                                    systemName:
                                        "checkmark.circle.fill"
                                )
                                
                                Text("Save Changes")
                            }
                            .font(
                                .system(
                                    size: 18,
                                    weight: .bold
                                )
                            )
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 56)
                            .background(oraBlue)
                            .cornerRadius(15)
                        }
                        .padding(.horizontal, 18)
                        .padding(.top, 4)
                    }
                    .padding(.bottom, 30)
                }
            }
            .navigationTitle("Edit Profile")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                
                ToolbarItem(
                    placement: .navigationBarLeading
                ) {
                    
                    Button("Cancel") {
                        dismiss()
                    }
                    .foregroundColor(oraBlue)
                }
            }
        }
    }
    
    // MARK: - Edit Text Field
    
    private func editTextField(
        title: String,
        icon: String,
        text: Binding<String>,
        keyboardType: UIKeyboardType
    ) -> some View {
        
        VStack(
            alignment: .leading,
            spacing: 7
        ) {
            
            Text(title)
                .font(
                    .system(
                        size: 14,
                        weight: .semibold
                    )
                )
                .foregroundColor(oraBlue)
            
            HStack(spacing: 10) {
                
                Image(systemName: icon)
                    .foregroundColor(oraCyan)
                    .frame(width: 22)
                
                TextField(
                    title,
                    text: text
                )
                .keyboardType(keyboardType)
                .textInputAutocapitalization(
                    .words
                )
            }
            .padding(.horizontal, 13)
            .frame(height: 50)
            .background(
                Color(
                    red: 0.97,
                    green: 0.98,
                    blue: 1.0
                )
            )
            .cornerRadius(11)
            .overlay(
                RoundedRectangle(
                    cornerRadius: 11
                )
                .stroke(
                    Color.gray.opacity(0.15),
                    lineWidth: 1
                )
            )
        }
    }
    
    // MARK: - Initials
    
    private var initials: String {
        
        let words = fullName
            .split(separator: " ")
            .map(String.init)
        
        if words.count >= 2 {
            
            return (
                String(words[0].prefix(1))
                +
                String(words[1].prefix(1))
            ).uppercased()
        }
        
        return String(
            fullName.prefix(1)
        ).uppercased()
    }
}

// MARK: - Preview

struct profile_view_Previews: PreviewProvider {
    
    static var previews: some View {
        
        NavigationStack {
            
            profile_view()
        }
    }
}
