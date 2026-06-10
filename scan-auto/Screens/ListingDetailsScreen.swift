import SwiftUI

extension ContentView {
    var listingDetailsScreen: some View {
        FlowScreen {
            VStack(alignment: .leading, spacing: Spacing.md) {
                ScrollView {
                    listingDetailsStepTitle
                    
                    VStack(spacing: Spacing.sm) {
                        FormField(title: "Make", text: $listing.make, placeholder: "BMW")
                        FormField(title: "Model", text: $listing.model, placeholder: "320d Touring")
                        FormField(title: "Year", text: $listing.year, placeholder: "2019", keyboardType: .numberPad)
                        FormField(title: "Mileage", text: $listing.mileage, placeholder: "120,000 mi")
                        FormField(title: "Fuel", text: $listing.fuelType, placeholder: "Diesel")
                        FormField(title: "Transmission", text: $listing.transmission, placeholder: "Automatic")
                        FormField(title: "Asking Price", text: $listing.askingPrice, placeholder: "$24,500")

                        VStack(alignment: .leading, spacing: Spacing.xs) {
                            Text("Description")
                                .font(.caption.weight(.semibold))
                                .foregroundStyle(Color.mutedText)
                            ZStack(alignment: .topLeading) {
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
        StepTitle(number: 3, title: "Listing Details", subtitle: "Fill the minimum fields needed to create a usable listing preview.")
    }
}
