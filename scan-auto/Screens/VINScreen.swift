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
                        vin = "1HGCM82633A004352"
                        vinScanError = nil
                        Task { await decodeCurrentVIN(force: true) }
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
                        .onSubmit {
                            Task { await decodeCurrentVIN(force: true) }
                        }
                        .onChange(of: vin) { _, newValue in
                            let normalizedVIN = newValue.trimmingCharacters(in: .whitespacesAndNewlines).uppercased()
                            if normalizedVIN.count == 17 {
                                Task { await decodeCurrentVIN() }
                            } else {
                                decodedVehicleDetails = nil
                                vinDecodeStatus = .idle
                            }
                        }
                }

                vinDecodeStatusView

                Spacer()

                PrimaryButton(title: "Continue to Photos", icon: "camera.fill", isDisabled: !canContinueFromVIN || vinDecodeStatus == .decoding) {
                    path.append(.photos)
                }
            }
        }
    }

    var vinStepTitle: some View {
        StepTitle(number: 1, title: "Capture VIN", subtitle: "Scan the VIN, then NHTSA vPIC will prefill editable vehicle details.")
    }

    @ViewBuilder
    var vinDecodeStatusView: some View {
        switch vinDecodeStatus {
        case .idle:
            EmptyView()
        case .decoding:
            Label("Decoding VIN with NHTSA vPIC...", systemImage: "arrow.triangle.2.circlepath")
                .font(.caption)
                .foregroundStyle(Color.secondaryText)
        case .decoded(let vehicleName):
            Label(vehicleName, systemImage: "checkmark.circle.fill")
                .font(.caption)
                .foregroundStyle(Color.lime)
        case .failed(let message):
            Label(message, systemImage: "exclamationmark.triangle.fill")
                .font(.caption)
                .foregroundStyle(.orange)
                .fixedSize(horizontal: false, vertical: true)
        }
    }
}
