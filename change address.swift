
import SwiftUI

// MARK: - Address Model

struct AddressItem: Identifiable, Codable, Equatable {
    var id = UUID()
    var name: String
    var label: String
    var phone: String
    var address: String
    var city: String
}

// MARK: - Change Address View

struct change_address: View {

    @Environment(\.dismiss) private var dismiss

    @AppStorage("savedDeliveryAddresses")
    private var savedAddressesData: Data = Data()

    @AppStorage("selectedDeliveryAddressID")
    private var selectedAddressID: String = ""

    @State private var addresses: [AddressItem] = []
    @State private var showingAddAddress = false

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

    private var selectedAddress: AddressItem? {
        addresses.first {
            $0.id.uuidString == selectedAddressID
        }
    }

    var body: some View {
        ZStack {
            pageBackground
                .ignoresSafeArea()

            VStack(spacing: 0) {

                // MARK: Header

                HStack(spacing: 14) {
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "arrow.left")
                            .font(.system(size: 20, weight: .semibold))
                            .foregroundStyle(.white)
                            .frame(width: 42, height: 42)
                            .background(.white.opacity(0.15))
                            .clipShape(Circle())
                    }

                    VStack(alignment: .leading, spacing: 4) {
                        Text("Delivery Address")
                            .font(.title2.bold())
                            .foregroundStyle(.white)

                        Text("Choose where your order goes")
                            .font(.caption)
                            .foregroundStyle(.white.opacity(0.8))
                    }

                    Spacer()
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 22)
                .background(
                    LinearGradient(
                        colors: [
                            oraBlue,
                            Color(red: 0.02, green: 0.47, blue: 0.96)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )

                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 20) {

                        // MARK: Selected Address

                        if let address = selectedAddress {
                            VStack(alignment: .leading, spacing: 12) {
                                Label(
                                    "CURRENT DELIVERY ADDRESS",
                                    systemImage: "checkmark.circle.fill"
                                )
                                .font(.caption.bold())
                                .foregroundStyle(.green)

                                addressDetails(address)

                                Text("This address is currently selected.")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                            .padding(18)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(.white)
                            .clipShape(RoundedRectangle(cornerRadius: 18))
                        }

                        // MARK: Saved Addresses

                        HStack {
                            Text("Your Addresses")
                                .font(.headline)

                            Spacer()

                            Text("\(addresses.count) saved")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }

                        if addresses.isEmpty {
                            VStack(spacing: 14) {
                                Image(systemName: "mappin.and.ellipse")
                                    .font(.system(size: 38))
                                    .foregroundStyle(oraBlue)

                                Text("No addresses yet")
                                    .font(.headline)

                                Text("Add your delivery address to place an order.")
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                                    .multilineTextAlignment(.center)

                                Button {
                                    showingAddAddress = true
                                } label: {
                                    Label(
                                        "Add Your First Address",
                                        systemImage: "plus"
                                    )
                                    .font(.subheadline.bold())
                                    .foregroundStyle(.white)
                                    .padding(.horizontal, 20)
                                    .padding(.vertical, 12)
                                    .background(oraBlue)
                                    .clipShape(Capsule())
                                }
                            }
                            .frame(maxWidth: .infinity)
                            .padding(25)
                            .background(.white)
                            .clipShape(RoundedRectangle(cornerRadius: 18))
                        } else {
                            ForEach(addresses) { address in
                                addressCard(address)
                            }
                        }

                        // MARK: Add Address Button

                        Button {
                            showingAddAddress = true
                        } label: {
                            HStack(spacing: 12) {
                                Image(systemName: "plus.circle.fill")
                                    .font(.title2)

                                Text("Add New Address")
                                    .font(.headline)

                                Spacer()

                                Image(systemName: "chevron.right")
                                    .font(.caption.bold())
                            }
                            .foregroundStyle(oraBlue)
                            .padding(17)
                            .background(.white)
                            .clipShape(RoundedRectangle(cornerRadius: 16))
                        }

                        Spacer(minLength: 15)
                    }
                    .padding(18)
                }

                // MARK: Use Address Button

                Button {
                    guard selectedAddress != nil else { return }
                    dismiss()
                } label: {
                    Text("Use This Address")
                        .font(.headline)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 17)
                        .background(
                            selectedAddress == nil
                                ? Color.gray
                                : oraBlue
                        )
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                }
                .disabled(selectedAddress == nil)
                .padding(.horizontal, 18)
                .padding(.top, 12)
                .padding(.bottom, 10)
                .background(pageBackground)
            }
            .ignoresSafeArea(edges: .top)
        }
        .navigationBarBackButtonHidden(true)
        .sheet(isPresented: $showingAddAddress) {
            addNewAddressSheet { newAddress in
                addresses.append(newAddress)
                selectedAddressID = newAddress.id.uuidString
                saveAddresses()
            }
        }
        .onAppear {
            loadAddresses()
        }
    }

    // MARK: - Address Card

    private func addressCard(_ address: AddressItem) -> some View {
        let isSelected = selectedAddressID == address.id.uuidString

        return Button {
            selectedAddressID = address.id.uuidString
        } label: {
            HStack(alignment: .top, spacing: 13) {

                Image(
                    systemName: address.label == "Home"
                        ? "house.fill"
                        : address.label == "Work"
                            ? "building.2.fill"
                            : "mappin.circle.fill"
                )
                .font(.title2)
                .foregroundStyle(oraBlue)
                .frame(width: 44, height: 44)
                .background(pageBackground)
                .clipShape(RoundedRectangle(cornerRadius: 12))

                VStack(alignment: .leading, spacing: 7) {
                    HStack {
                        Text(address.label)
                            .font(.headline)
                            .foregroundStyle(.primary)

                        if isSelected {
                            Text("SELECTED")
                                .font(.system(size: 9, weight: .bold))
                                .foregroundStyle(.green)
                        }
                    }

                    Text(address.name)
                        .font(.subheadline.bold())
                        .foregroundStyle(.primary)

                    Text(address.phone)
                        .font(.caption)
                        .foregroundStyle(.secondary)

                    Text(address.address)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)

                    Text(address.city)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }

                Spacer(minLength: 0)

                Image(
                    systemName: isSelected
                        ? "checkmark.circle.fill"
                        : "circle"
                )
                .font(.title3)
                .foregroundStyle(isSelected ? .green : .gray)
            }
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(.white)
            .clipShape(RoundedRectangle(cornerRadius: 18))
            .overlay {
                RoundedRectangle(cornerRadius: 18)
                    .stroke(
                        isSelected ? oraBlue : Color.clear,
                        lineWidth: 1.5
                    )
            }
        }
        .buttonStyle(.plain)
        .contextMenu {
            Button(role: .destructive) {
                deleteAddress(address)
            } label: {
                Label("Delete Address", systemImage: "trash")
            }
        }
    }

    // MARK: - Selected Address Details

    private func addressDetails(_ address: AddressItem) -> some View {
        VStack(alignment: .leading, spacing: 7) {
            Text(address.name)
                .font(.headline)

            Text(address.phone)
                .font(.subheadline)

            Text(address.address)
                .font(.subheadline)

            Text(address.city)
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
    }

    // MARK: - Save and Load

    private func saveAddresses() {
        if let data = try? JSONEncoder().encode(addresses) {
            savedAddressesData = data
        }
    }

    private func loadAddresses() {
        guard !savedAddressesData.isEmpty else { return }

        if let decoded = try? JSONDecoder().decode(
            [AddressItem].self,
            from: savedAddressesData
        ) {
            addresses = decoded
        }
    }

    private func deleteAddress(_ address: AddressItem) {
        addresses.removeAll { $0.id == address.id }

        if selectedAddressID == address.id.uuidString {
            selectedAddressID = addresses.first?.id.uuidString ?? ""
        }

        saveAddresses()
    }
}

// MARK: - Add New Address Sheet

struct addNewAddressSheet: View {

    @Environment(\.dismiss) private var dismiss

    let onSave: (AddressItem) -> Void

    @State private var name = ""
    @State private var phone = ""
    @State private var address = ""
    @State private var city = ""
    @State private var label = "Home"

    @State private var showValidation = false

    private let oraBlue = Color(
        red: 0.02,
        green: 0.18,
        blue: 0.58
    )

    private var formIsValid: Bool {
        !name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !phone.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !address.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !city.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Address Type") {
                    Picker("Save As", selection: $label) {
                        Text("Home").tag("Home")
                        Text("Work").tag("Work")
                        Text("Other").tag("Other")
                    }
                    .pickerStyle(.segmented)
                }

                Section("Contact Information") {
                    TextField("Full Name", text: $name)
                        .textContentType(.name)

                    TextField("Phone Number", text: $phone)
                        .keyboardType(.phonePad)
                        .textContentType(.telephoneNumber)
                }

                Section("Delivery Location") {
                    TextField("Street / House Address", text: $address)

                    TextField("City", text: $city)
                        .textContentType(.addressCity)
                }

                if showValidation && !formIsValid {
                    Section {
                        Text("Please complete all fields before saving.")
                            .font(.caption)
                            .foregroundStyle(.red)
                    }
                }

                Section {
                    Button {
                        saveAddress()
                    } label: {
                        Text("Save Address")
                            .font(.headline)
                            .foregroundStyle(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 8)
                    }
                    .listRowBackground(oraBlue)
                }
            }
            .navigationTitle("Add New Address")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }        }
    }

    private func saveAddress() {
        showValidation = true

        guard formIsValid else { return }

        let newAddress = AddressItem(
            name: name.trimmingCharacters(in: .whitespacesAndNewlines),
            label: label,
            phone: phone.trimmingCharacters(in: .whitespacesAndNewlines),
            address: address.trimmingCharacters(in: .whitespacesAndNewlines),
            city: city.trimmingCharacters(in: .whitespacesAndNewlines)
        )

        onSave(newAddress)
        dismiss()
    }
}

// MARK: - Preview

struct change_address_Previews: PreviewProvider {
    static var previews: some View {
        NavigationStack {
            change_address()
        }
    }
}
