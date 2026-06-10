import SwiftUI

extension ContentView {
    var vinScreen: some View {
        FlowScreen {
            VStack(alignment: .leading, spacing: Spacing.lg) {
                vinStepTitle

                VStack(spacing: Spacing.md) {
                    ZStack {
                        RoundedRectangle(cornerRadius: 8)
                            .fill(Color.black.opacity(0.35))
                            .overlay(
                                RoundedRectangle(cornerRadius: 8)
                                    .stroke(Color.lime.opacity(0.7), lineWidth: 2)
                            )
                            .frame(height: 170)

                        VStack(spacing: Spacing.sm) {
                            Image(systemName: "barcode.viewfinder")
                                .font(.system(size: 46, weight: .semibold))
                                .foregroundStyle(Color.lime)
                            Text("Scan VIN")
                                .font(.headline)
                                .foregroundStyle(.white)
                            Text(VINScannerView.isScannerAvailable ? "Point the camera at a VIN barcode or printed 17-character VIN." : "Scanner unavailable on this device. Use manual entry or the demo VIN.")
                                .font(.subheadline)
                                .foregroundStyle(Color.mutedText)
                                .multilineTextAlignment(.center)
                                .padding(.horizontal, Spacing.md)
                        }
                    }

                    PrimaryButton(title: "Open VIN Scanner", icon: "barcode.viewfinder", isDisabled: !VINScannerView.isScannerAvailable) {
                        showingVINScanner = true
                    }

                    Button {
                        vin = "WBA8E9G59JNU12345"
                        vinScanError = nil
                        hydrateListingFromVIN()
                    } label: {
                        Label("Use demo VIN", systemImage: "wand.and.stars")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(SecondaryButtonStyle())
                }

                if let vinScanError {
                    Label(vinScanError, systemImage: "exclamationmark.triangle.fill")
                        .font(.caption)
                        .foregroundStyle(.orange)
                        .fixedSize(horizontal: false, vertical: true)
                }

                VStack(alignment: .leading, spacing: Spacing.xs) {
                    Text("VIN")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.mutedText)
                    TextField("Enter VIN", text: $vin)
                        .textInputAutocapitalization(.characters)
                        .autocorrectionDisabled()
                        .font(.title3.monospaced())
                        .padding(Spacing.md)
                        .background(Color.card, in: RoundedRectangle(cornerRadius: 8))
                        .foregroundStyle(.white)
                        .onChange(of: vin) { _, _ in hydrateListingFromVIN() }
                }

                Spacer()

                PrimaryButton(title: "Continue to Photos", icon: "camera.fill", isDisabled: !canContinueFromVIN) {
                    path.append(.photos)
                }
            }
        }
    }

    var vinStepTitle: some View {
        StepTitle(number: 1, title: "Capture VIN", subtitle: "Scan the barcode or printed VIN, then confirm it before taking photos.")
    }
}
