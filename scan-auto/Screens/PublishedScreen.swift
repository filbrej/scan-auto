import SwiftUI

extension ContentView {
    var publishedScreen: some View {
        FlowScreen {
            VStack(spacing: Spacing.lg) {
                Spacer()

                ZStack {
                    Circle()
                        .fill(Color.lime)
                        .frame(width: 104, height: 104)
                    Image(systemName: "checkmark")
                        .font(.system(size: 48, weight: .bold))
                        .foregroundStyle(Color.ink)
                }

                VStack(spacing: Spacing.xs) {
                    Text("Listing Draft Created")
                        .font(.largeTitle.weight(.bold))
                        .foregroundStyle(.white)
                        .multilineTextAlignment(.center)
                    Text("The prototype flow is complete. A real MVP can connect this draft to marketplace publishing or a concierge review queue.")
                        .font(.body)
                        .foregroundStyle(Color.secondaryText)
                        .multilineTextAlignment(.center)
                        .lineSpacing(3)
                }

                VStack(spacing: Spacing.xs) {
                    SummaryRow(label: "VIN", value: vin)
                    SummaryRow(label: "Photos", value: "\(capturedPhotos.count)")
                    SummaryRow(label: "Listing", value: listingTitle)
                }
                .padding(Spacing.md)
                .background(Color.card, in: RoundedRectangle(cornerRadius: 8))

                Spacer()

                PrimaryButton(title: "Start Another", icon: "plus") {
                    resetFlow()
                }
            }
        }
    }
}
