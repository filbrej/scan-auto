import Foundation

struct VehicleDetails {
    let vin: String
    let year: String
    let make: String
    let model: String
    let trim: String
    let bodyStyle: String
    let vehicleType: String
    let fuelType: String
    let transmission: String
    let driveType: String
    let engine: String

    var hasCoreDetails: Bool {
        !year.isEmpty || !make.isEmpty || !model.isEmpty
    }

    var displayName: String {
        [year, make, model, trim]
            .filter { !$0.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty }
            .joined(separator: " ")
    }
}
