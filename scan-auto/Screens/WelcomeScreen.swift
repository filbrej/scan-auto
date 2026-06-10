import SwiftUI

extension ContentView {
    var welcomeScreen: some View {
        FlowScreen {
            VStack(alignment: .leading, spacing: Spacing.lg) {
                Spacer(minLength: Spacing.xs)

                VStack(alignment: .leading, spacing: Spacing.sm) {
                    Text("Create a car listing from a VIN and guided photos.")
                        .font(.largeTitle.weight(.bold))
                        .foregroundStyle(.white)
                        .fixedSize(horizontal: false, vertical: true)
                }

                VStack(spacing: Spacing.sm) {
                    FeatureRow(icon: "barcode.viewfinder", title: "Scan or enter VIN", detail: "Start with a VIN so the listing has a vehicle identity.")
                    FeatureRow(icon: "camera.viewfinder", title: "Capture guided photos", detail: "Follow a short shot list for the exterior, interior, odometer, and details.")
                    FeatureRow(icon: "doc.text.magnifyingglass", title: "Review the draft", detail: "Edit the price and details before mock publishing.")
                }

                Spacer()

                PrimaryButton(title: "Start", icon: "arrow.right") {
                    path.append(.vin)
                }
            }
        }
    }
}
