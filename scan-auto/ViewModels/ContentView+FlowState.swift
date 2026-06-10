import PhotosUI
import SwiftUI
import UIKit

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
        [listing.year, listing.make, listing.model]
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

    func hydrateListingFromVIN() {
        // VIN decoding will eventually feed suggestions. For now, suggestions stay as placeholders.
    }

    func resetFlow() {
        vin = ""
        listing = CarListingDraft()
        capturedPhotos = []
        activePhotoStep = nil
        path.removeAll()
    }
}
