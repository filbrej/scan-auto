import SwiftUI

extension ContentView {
    var listingDetailsScreen: some View {
        FlowScreen {
            VStack(alignment: .leading, spacing: Spacing.md) {
                ScrollView {
                    listingDetailsStepTitle

                    VStack(spacing: Spacing.sm) {
                        FormField(title: "Make", text: $listing.make, placeholder: "Decoded from VIN")
                        FormField(title: "Model", text: $listing.model, placeholder: "Decoded from VIN")
                        FormField(title: "Year", text: $listing.year, placeholder: "Decoded from VIN", keyboardType: .numberPad)
                        FormField(title: "Trim", text: $listing.trim, placeholder: "Decoded from VIN when available")
                        FormField(title: "Body Style", text: $listing.bodyStyle, placeholder: "Decoded from VIN when available")
                        FormField(title: "Engine", text: $listing.engine, placeholder: "Decoded from VIN when available")
                        FormField(title: "Drive Type", text: $listing.driveType, placeholder: "Decoded from VIN when available")
                        FormField(title: "Fuel", text: $listing.fuelType, placeholder: "Decoded from VIN when available")
                        FormField(title: "Transmission", text: $listing.transmission, placeholder: "Decoded from VIN when available")
                        FormField(title: "Mileage", text: $listing.mileage, placeholder: "Enter current mileage")
                        FormField(title: "Asking Price", text: $listing.askingPrice, placeholder: "Enter asking price")

                        VStack(alignment: .leading, spacing: Spacing.xs) {
                            Text("Description")
                                .font(.caption.weight(.semibold))
                                .foregroundStyle(Color.mutedText)
                            ZStack(alignment: .topLeading) {
                                if listing.description.isEmpty {
                                    Text("Add seller notes, condition, recent service, options, or anything not covered by the VIN decode.")
                                        .foregroundStyle(Color.placeholderText)
                                        .padding(Spacing.md)
                                }

                                TextEditor(text: $listing.description)
                                    .frame(minHeight: 130)
                                    .scrollContentBackground(.hidden)
                                    .padding(Spacing.xs)
                                    .background(Color.clear)
                                    .foregroundStyle(.white)
                            }
                            .background(Color.card, in: RoundedRectangle(cornerRadius: 8))
                        }
                    }
                    .padding(.bottom, Spacing.xs)
                }
                .scrollDismissesKeyboard(.interactively)

                PrimaryButton(title: "Preview Listing", icon: "eye.fill", isDisabled: !canCreateListing) {
                    path.append(.preview)
                }
            }
        }
    }

    var listingDetailsStepTitle: some View {
        StepTitle(number: 3, title: "Review Vehicle Details", subtitle: "NHTSA vPIC prefilled the decoded fields. Add mileage, price, and any seller notes before previewing.")
    }
}
