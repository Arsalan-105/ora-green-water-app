//
//  address view.swift
//  Ora Green
//
//  Created by MV on 03/09/2026.
//

import SwiftUI

// MARK: - Address Model

struct DeliveryAddress: Identifiable, Codable {
    
    var id = UUID()
    var label: String
    var fullName: String
    var phoneNumber: String
    var houseNumber: String
    var streetAddress: String
    var area: String
    var city: String
    var postalCode: String
    var additionalInstructions: String
    var isDefault: Bool
}

// MARK: - Address View

struct address_view: View {
    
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
    
    private let pageBackground = Color(
        red: 0.91,
        green: 0.95,
        blue: 0.99
    )
    
    // MARK: - State
    
    @State private var addresses: [DeliveryAddress] = []
    @State private var showingAddAddress = false
    @State private var selectedAddressID: UUID?
    
    // MARK: - Body
    
    var body: some View {
        
        ZStack {
            
            pageBackground
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                
                // MARK: Header
                
                header
                
                // MARK: Address List
                
                if addresses.isEmpty {
                    
                    emptyAddressView
                    
                } else {
                    
                    ScrollView {
                        
                        LazyVStack(spacing: 16) {
                            
                            ForEach(addresses) { address in
                                
                                addressCard(address)
                            }
                        }
                        .padding(.horizontal, 18)
                        .padding(.top, 20)
                        .padding(.bottom, 100)
                    }
                }
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar(.hidden, for: .navigationBar)
        .onAppear {
            loadAddresses()
        }
        .sheet(isPresented: $showingAddAddress) {
            
            AddAddressView { newAddress in
                
                addAddress(newAddress)
            }
        }
    }
    
    // MARK: - Header
    
    private var header: some View {
        
        HStack(spacing: 14) {
            
            // MARK: Back Button
            
            Button {
                
                dismiss()
                
            } label: {
                
                Image(systemName: "chevron.left")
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
            
            // MARK: Title
            
            VStack(
                alignment: .leading,
                spacing: 4
            ) {
                
                Text("My Addresses")
                    .font(
                        .system(
                            size: 27,
                            weight: .bold
                        )
                    )
                    .foregroundColor(.white)
                
                Text("Manage your delivery addresses")
                    .font(
                        .system(
                            size: 15,
                            weight: .regular
                        )
                    )
                    .foregroundColor(
                        .white.opacity(0.78)
                    )
            }
            
            Spacer()
            
            // MARK: Add Button
            
            Button {
                
                showingAddAddress = true
                
            } label: {
                
                Image(systemName: "plus")
                    .font(
                        .system(
                            size: 21,
                            weight: .bold
                        )
                    )
                    .foregroundColor(oraBlue)
                    .frame(
                        width: 48,
                        height: 48
                    )
                    .background(Color.white)
                    .clipShape(Circle())
            }
            .buttonStyle(.plain)
        }
        .padding(.horizontal, 20)
        .padding(.top, 18)
        .padding(.bottom, 18)
        .background(oraBlue)
    }
    
    // MARK: - Empty Address View
    
    private var emptyAddressView: some View {
        
        VStack(spacing: 18) {
            
            Spacer()
            
            ZStack {
                
                Circle()
                    .fill(
                        oraCyan.opacity(0.15)
                    )
                    .frame(
                        width: 110,
                        height: 110
                    )
                
                Image(
                    systemName: "mappin.and.ellipse"
                )
                .font(
                    .system(
                        size: 45,
                        weight: .medium
                    )
                )
                .foregroundColor(oraCyan)
            }
            
            Text("No Address Saved")
                .font(
                    .system(
                        size: 23,
                        weight: .bold
                    )
                )
                .foregroundColor(oraBlue)
            
            Text(
                "Add your delivery address to make\nordering from Ora Green easier."
            )
            .font(
                .system(
                    size: 16,
                    weight: .regular
                )
            )
            .multilineTextAlignment(.center)
            .foregroundColor(.gray)
            
            Button {
                
                showingAddAddress = true
                
            } label: {
                
                HStack(spacing: 10) {
                    
                    Image(systemName: "plus")
                    
                    Text("Add New Address")
                }
                .font(
                    .system(
                        size: 17,
                        weight: .semibold
                    )
                )
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .frame(height: 54)
                .background(oraBlue)
                .cornerRadius(15)
            }
            .buttonStyle(.plain)
            .padding(.horizontal, 45)
            .padding(.top, 8)
            
            Spacer()
        }
    }
    
    // MARK: - Address Card
    
    private func addressCard(
        _ address: DeliveryAddress
    ) -> some View {
        
        VStack(
            alignment: .leading,
            spacing: 0
        ) {
            
            // MARK: Card Header
            
            HStack {
                
                HStack(spacing: 10) {
                    
                    ZStack {
                        
                        Circle()
                            .fill(
                                oraCyan.opacity(0.16)
                            )
                            .frame(
                                width: 42,
                                height: 42
                            )
                        
                        Image(
                            systemName:
                                address.label.lowercased() == "work"
                                ? "building.2.fill"
                                : address.label.lowercased() == "other"
                                ? "mappin.circle.fill"
                                : "house.fill"
                        )
                        .foregroundColor(oraCyan)
                    }
                    
                    Text(address.label)
                        .font(
                            .system(
                                size: 19,
                                weight: .bold
                            )
                        )
                        .foregroundColor(oraBlue)
                }
                
                Spacer()
                
                if address.isDefault {
                    
                    Text("DEFAULT")
                        .font(
                            .system(
                                size: 11,
                                weight: .bold
                            )
                        )
                        .foregroundColor(.white)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background(oraCyan)
                        .cornerRadius(8)
                }
            }
            
            Divider()
                .padding(.vertical, 14)
            
            // MARK: Address Information
            
            VStack(
                alignment: .leading,
                spacing: 9
            ) {
                
                addressInfoRow(
                    icon: "person.fill",
                    text: address.fullName
                )
                
                addressInfoRow(
                    icon: "phone.fill",
                    text: address.phoneNumber
                )
                
                addressInfoRow(
                    icon: "house.fill",
                    text:
                        "\(address.houseNumber), \(address.streetAddress)"
                )
                
                addressInfoRow(
                    icon: "mappin.circle.fill",
                    text:
                        "\(address.area), \(address.city)"
                )
                
                if !address.postalCode.isEmpty {
                    
                    addressInfoRow(
                        icon: "envelope.fill",
                        text:
                            "Postal Code: \(address.postalCode)"
                    )
                }
                
                if !address.additionalInstructions.isEmpty {
                    
                    addressInfoRow(
                        icon: "note.text",
                        text:
                            address.additionalInstructions
                    )
                }
            }
            
            // MARK: Buttons
            
            HStack(spacing: 12) {
                
                Button {
                    
                    setDefault(address)
                    
                } label: {
                    
                    HStack(spacing: 6) {
                        
                        Image(
                            systemName:
                                address.isDefault
                                ? "checkmark.circle.fill"
                                : "circle"
                        )
                        
                        Text(
                            address.isDefault
                            ? "Default Address"
                            : "Make Default"
                        )
                    }
                    .font(
                        .system(
                            size: 14,
                            weight: .semibold
                        )
                    )
                    .foregroundColor(
                        address.isDefault
                        ? oraCyan
                        : oraBlue
                    )
                    .frame(maxWidth: .infinity)
                    .frame(height: 44)
                    .background(
                        address.isDefault
                        ? oraCyan.opacity(0.12)
                        : oraBlue.opacity(0.08)
                    )
                    .cornerRadius(12)
                }
                .buttonStyle(.plain)
                
                Button {
                    
                    deleteAddress(address)
                    
                } label: {
                    
                    Image(systemName: "trash")
                        .font(
                            .system(
                                size: 17,
                                weight: .medium
                            )
                        )
                        .foregroundColor(.red)
                        .frame(
                            width: 48,
                            height: 44
                        )
                        .background(
                            Color.red.opacity(0.08)
                        )
                        .cornerRadius(12)
                }
                .buttonStyle(.plain)
            }
            .padding(.top, 16)
        }
        .padding(18)
        .background(Color.white)
        .cornerRadius(20)
        .shadow(
            color: Color.black.opacity(0.07),
            radius: 10,
            x: 0,
            y: 4
        )
    }
    
    // MARK: - Address Info Row
    
    private func addressInfoRow(
        icon: String,
        text: String
    ) -> some View {
        
        HStack(
            alignment: .top,
            spacing: 11
        ) {
            
            Image(systemName: icon)
                .font(
                    .system(
                        size: 15,
                        weight: .medium
                    )
                )
                .foregroundColor(oraCyan)
                .frame(width: 22)
            
            Text(text)
                .font(
                    .system(
                        size: 15,
                        weight: .regular
                    )
                )
                .foregroundColor(
                    Color.gray.opacity(0.9)
                )
            
            Spacer()
        }
    }
    
    // MARK: - Add Address
    
    private func addAddress(
        _ newAddress: DeliveryAddress
    ) {
        
        if newAddress.isDefault {
            
            for index in addresses.indices {
                
                addresses[index].isDefault = false
            }
        }
        
        addresses.append(newAddress)
        
        if newAddress.isDefault {
            selectedAddressID = newAddress.id
        }
        
        saveAddresses()
    }
    
    // MARK: - Set Default
    
    private func setDefault(
        _ address: DeliveryAddress
    ) {
        
        for index in addresses.indices {
            
            addresses[index].isDefault =
                addresses[index].id == address.id
        }
        
        selectedAddressID = address.id
        
        saveAddresses()
    }
    
    // MARK: - Delete Address
    
    private func deleteAddress(
        _ address: DeliveryAddress
    ) {
        
        let wasDefault = address.isDefault
        
        addresses.removeAll {
            $0.id == address.id
        }
        
        // If the default address was deleted,
        // automatically make the first remaining
        // address the default.
        
        if wasDefault && !addresses.isEmpty {
            
            addresses[0].isDefault = true
            selectedAddressID = addresses[0].id
        }
        
        saveAddresses()
    }
    
    // MARK: - Save Addresses
    
    private func saveAddresses() {
        
        do {
            
            let data = try JSONEncoder()
                .encode(addresses)
            
            UserDefaults.standard.set(
                data,
                forKey: "oraGreenAddresses"
            )
            
        } catch {
            
            print(
                "Failed to save addresses: \(error)"
            )
        }
    }
    
    // MARK: - Load Addresses
    
    private func loadAddresses() {
        
        guard let data =
                UserDefaults.standard.data(
                    forKey: "oraGreenAddresses"
                )
        else {
            return
        }
        
        do {
            
            addresses = try JSONDecoder()
                .decode(
                    [DeliveryAddress].self,
                    from: data
                )
            
            if let defaultAddress =
                addresses.first(where: {
                    $0.isDefault
                }) {
                
                selectedAddressID =
                    defaultAddress.id
            }
            
        } catch {
            
            print(
                "Failed to load addresses: \(error)"
            )
        }
    }
}

// MARK: - Add Address View

struct AddAddressView: View {
    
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
    
    // MARK: - Save Action
    
    let onSave: (DeliveryAddress) -> Void
    
    // MARK: - Form State
    
    @State private var selectedLabel = "Home"
    
    @State private var fullName = ""
    @State private var phoneNumber = ""
    
    @State private var houseNumber = ""
    @State private var streetAddress = ""
    @State private var area = ""
    @State private var city = ""
    @State private var postalCode = ""
    
    @State private var additionalInstructions = ""
    
    @State private var isDefault = false
    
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
                        
                        // MARK: Address Type
                        
                        formSection(
                            title: "Address Type",
                            icon: "tag.fill"
                        ) {
                            
                            HStack(spacing: 12) {
                                
                                labelButton(
                                    title: "Home",
                                    icon: "house.fill"
                                )
                                
                                labelButton(
                                    title: "Work",
                                    icon: "building.2.fill"
                                )
                                
                                labelButton(
                                    title: "Other",
                                    icon: "mappin.circle.fill"
                                )
                            }
                        }
                        
                        // MARK: Contact Information
                        
                        formSection(
                            title: "Contact Information",
                            icon: "person.fill"
                        ) {
                            
                            customTextField(
                                title: "Full Name",
                                placeholder: "Enter full name",
                                text: $fullName,
                                keyboardType: .default
                            )
                            
                            customTextField(
                                title: "Phone Number",
                                placeholder: "03XXXXXXXXX",
                                text: $phoneNumber,
                                keyboardType: .phonePad
                            )
                        }
                        
                        // MARK: Delivery Address
                        
                        formSection(
                            title: "Delivery Address",
                            icon: "mappin.and.ellipse"
                        ) {
                            
                            customTextField(
                                title: "House / Flat Number",
                                placeholder: "e.g. House 25",
                                text: $houseNumber,
                                keyboardType: .default
                            )
                            
                            customTextField(
                                title: "Street Address",
                                placeholder: "Street name",
                                text: $streetAddress,
                                keyboardType: .default
                            )
                            
                            customTextField(
                                title: "Area / Locality",
                                placeholder: "Area or locality",
                                text: $area,
                                keyboardType: .default
                            )
                            
                            customTextField(
                                title: "City",
                                placeholder: "City",
                                text: $city,
                                keyboardType: .default
                            )
                            
                            customTextField(
                                title: "Postal Code",
                                placeholder: "Postal code",
                                text: $postalCode,
                                keyboardType: .numberPad
                            )
                        }
                        
                        // MARK: Delivery Instructions
                        
                        formSection(
                            title: "Delivery Instructions",
                            icon: "note.text"
                        ) {
                            
                            VStack(
                                alignment: .leading,
                                spacing: 7
                            ) {
                                
                                Text("Additional Instructions")
                                    .font(
                                        .system(
                                            size: 14,
                                            weight: .semibold
                                        )
                                    )
                                    .foregroundColor(oraBlue)
                                
                                TextEditor(
                                    text:
                                        $additionalInstructions
                                )
                                .frame(height: 100)
                                .padding(8)
                                .background(Color.white)
                                .cornerRadius(12)
                                .overlay(
                                    RoundedRectangle(
                                        cornerRadius: 12
                                    )
                                    .stroke(
                                        Color.gray.opacity(0.15),
                                        lineWidth: 1
                                    )
                                )
                            }
                        }
                        
                        // MARK: Default Address
                        
                        Button {
                            
                            isDefault.toggle()
                            
                        } label: {
                            
                            HStack {
                                
                                Image(
                                    systemName:
                                        isDefault
                                        ? "checkmark.square.fill"
                                        : "square"
                                )
                                .font(
                                    .system(
                                        size: 23,
                                        weight: .medium
                                    )
                                )
                                .foregroundColor(
                                    isDefault
                                    ? oraCyan
                                    : Color.gray
                                )
                                
                                VStack(
                                    alignment: .leading,
                                    spacing: 3
                                ) {
                                    
                                    Text(
                                        "Set as Default Address"
                                    )
                                    .font(
                                        .system(
                                            size: 16,
                                            weight: .semibold
                                        )
                                    )
                                    .foregroundColor(oraBlue)
                                    
                                    Text(
                                        "Use this address for future orders"
                                    )
                                    .font(
                                        .system(size: 13)
                                    )
                                    .foregroundColor(.gray)
                                }
                                
                                Spacer()
                            }
                            .padding(16)
                            .background(Color.white)
                            .cornerRadius(15)
                        }
                        .buttonStyle(.plain)
                        
                        // MARK: Save Button
                        
                        Button {
                            
                            saveAddress()
                            
                        } label: {
                            
                            HStack(spacing: 10) {
                                
                                Image(
                                    systemName:
                                        "checkmark.circle.fill"
                                )
                                
                                Text("Save Address")
                            }
                            .font(
                                .system(
                                    size: 18,
                                    weight: .bold
                                )
                            )
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 58)
                            .background(
                                isFormValid
                                ? oraBlue
                                : Color.gray.opacity(0.4)
                            )
                            .cornerRadius(16)
                        }
                        .disabled(!isFormValid)
                        .padding(.bottom, 30)
                    }
                    .padding(18)
                }
            }
            .navigationTitle("Add Address")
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
    
    // MARK: - Form Validation
    
    private var isFormValid: Bool {
        
        !fullName
            .trimmingCharacters(
                in: .whitespacesAndNewlines
            )
            .isEmpty
        &&
        !phoneNumber
            .trimmingCharacters(
                in: .whitespacesAndNewlines
            )
            .isEmpty
        &&
        !houseNumber
            .trimmingCharacters(
                in: .whitespacesAndNewlines
            )
            .isEmpty
        &&
        !streetAddress
            .trimmingCharacters(
                in: .whitespacesAndNewlines
            )
            .isEmpty
        &&
        !area
            .trimmingCharacters(
                in: .whitespacesAndNewlines
            )
            .isEmpty
        &&
        !city
            .trimmingCharacters(
                in: .whitespacesAndNewlines
            )
            .isEmpty
    }
    
    // MARK: - Label Button
    
    private func labelButton(
        title: String,
        icon: String
    ) -> some View {
        
        Button {
            
            selectedLabel = title
            
        } label: {
            
            VStack(spacing: 7) {
                
                Image(systemName: icon)
                    .font(
                        .system(
                            size: 20,
                            weight: .medium
                        )
                    )
                
                Text(title)
                    .font(
                        .system(
                            size: 13,
                            weight: .semibold
                        )
                    )
            }
            .foregroundColor(
                selectedLabel == title
                ? .white
                : oraBlue
            )
            .frame(maxWidth: .infinity)
            .frame(height: 70)
            .background(
                selectedLabel == title
                ? oraBlue
                : Color.white
            )
            .cornerRadius(13)
        }
        .buttonStyle(.plain)
    }
    
    // MARK: - Form Section
    
    private func formSection<Content: View>(
        title: String,
        icon: String,
        @ViewBuilder content: () -> Content
    ) -> some View {
        
        VStack(
            alignment: .leading,
            spacing: 14
        ) {
            
            HStack(spacing: 9) {
                
                Image(systemName: icon)
                    .foregroundColor(oraCyan)
                
                Text(title)
                    .font(
                        .system(
                            size: 18,
                            weight: .bold
                        )
                    )
                    .foregroundColor(oraBlue)
            }
            
            content()
        }
        .padding(17)
        .background(Color.white)
        .cornerRadius(17)
        .shadow(
            color: Color.black.opacity(0.04),
            radius: 7,
            x: 0,
            y: 3
        )
    }
    
    // MARK: - Text Field
    
    private func customTextField(
        title: String,
        placeholder: String,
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
            
            TextField(
                placeholder,
                text: text
            )
            .keyboardType(keyboardType)
            .textInputAutocapitalization(.words)
            .padding(.horizontal, 14)
            .frame(height: 48)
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
    
    // MARK: - Save Address
    
    private func saveAddress() {
        
        let newAddress = DeliveryAddress(
            label: selectedLabel,
            fullName: fullName,
            phoneNumber: phoneNumber,
            houseNumber: houseNumber,
            streetAddress: streetAddress,
            area: area,
            city: city,
            postalCode: postalCode,
            additionalInstructions:
                additionalInstructions,
            isDefault: isDefault
        )
        
        onSave(newAddress)
        
        dismiss()
    }
}

// MARK: - Preview

struct address_view_Previews: PreviewProvider {
    
    static var previews: some View {
        
        NavigationStack {
            
            address_view()
        }
    }
}
