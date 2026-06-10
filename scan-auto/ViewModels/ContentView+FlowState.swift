import PhotosUI
import SwiftUI
import UIKit

enum VINDecodeStatus: Equatable {
    case idle
    case decoding
    case decoded(String)
    case failed(String)
}

extension ContentView {
    var currentFlowStep: FlowStep {
        path.last?.flowStep ?? .welcome
    }

    var completedPhotoCount: Int {
        Set(capturedPhotos.map(\.step)).count
    }

    var canContinueFromVIN: Bool {
        vin.trimmingCharacters(in: .whitespacesAndNewlines).count >= 11
    }

    var canCreateListing: Bool {
        !listing.make.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !listing.model.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !listing.year.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !listing.mileage.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !listing.askingPrice.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    var listingTitle: String {
        [listing.year, listing.make, listing.model, listing.trim]
            .filter { !$0.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty }
            .joined(separator: " ")
    }

    @MainActor
    func importPhoto(_ item: PhotosPickerItem, for step: PhotoStep) async {
        guard let data = try? await item.loadTransferable(type: Data.self),
              let image = UIImage(data: data) else {
            return
        }

        capturedPhotos.removeAll { $0.step == step }
        capturedPhotos.append(VehiclePhoto(step: step, image: image))
    }

    @MainActor
    func decodeCurrentVIN(force: Bool = false) async {
        let normalizedVIN = vin.trimmingCharacters(in: .whitespacesAndNewlines).uppercased()
        guard normalizedVIN.count == 17 else {
            vinDecodeStatus = .idle
            return
        }
        guard force || normalizedVIN != lastDecodedVIN else { return }

        vin = normalizedVIN
        vinDecodeStatus = .decoding

        do {
            let details = try await NHTSAVINDecoderService().decode(vin: normalizedVIN)
            decodedVehicleDetails = details
            listing.apply(vehicleDetails: details)
            lastDecodedVIN = normalizedVIN
            vinDecodeStatus = .decoded(details.displayName.isEmpty ? "Vehicle details loaded" : details.displayName)
        } catch {
            vinDecodeStatus = .failed(error.localizedDescription)
        }
    }

    func hydrateListingFromVIN() {
        // VIN details are loaded asynchronously through NHTSAVINDecoderService.
    }

    func resetFlow() {
        vin = ""
        listing = CarListingDraft()
        capturedPhotos = []
        activePhotoStep = nil
        decodedVehicleDetails = nil
        vinDecodeStatus = .idle
        lastDecodedVIN = ""
        path.removeAll()
    }
}
