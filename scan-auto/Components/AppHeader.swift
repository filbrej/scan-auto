import SwiftUI

extension ContentView {
    var appHeader: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            HStack(spacing: Spacing.sm) {
                ZStack {
                    RoundedRectangle(cornerRadius: 8)
                        .fill(Color.lime)
                        .frame(width: 42, height: 42)
                    Image(systemName: "car.side.front.open.fill")
                        .font(.title3)
                        .foregroundStyle(Color.ink)
                }

                VStack(alignment: .leading, spacing: Spacing.xs) {
                    Text("Scan Auto")
                        .font(.title2.weight(.bold))
                        .foregroundStyle(.white)
                    Text("VIN, photos, listing draft")
                        .font(.subheadline)
                        .foregroundStyle(Color.mutedText)
                }
            }

            ProgressView(value: currentFlowStep.progress)
                .tint(.lime)
                .background(Color.panel, in: Capsule())
        }
        .padding(.horizontal, Spacing.lg)
        .padding(.top, Spacing.sm)
        .padding(.bottom, Spacing.sm)
    }
}
