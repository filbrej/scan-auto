import Foundation

struct CarListingDraft {
    var make = ""
    var model = ""
    var year = ""
    var trim = ""
    var bodyStyle = ""
    var engine = ""
    var driveType = ""
    var mileage = ""
    var fuelType = ""
    var transmission = ""
    var askingPrice = ""
    var description = ""

    mutating func apply(vehicleDetails: VehicleDetails) {
        if !vehicleDetails.make.isEmpty { make = vehicleDetails.make }
        if !vehicleDetails.model.isEmpty { model = vehicleDetails.model }
        if !vehicleDetails.year.isEmpty { year = vehicleDetails.year }
        if !vehicleDetails.trim.isEmpty { trim = vehicleDetails.trim }
        if !vehicleDetails.bodyStyle.isEmpty { bodyStyle = vehicleDetails.bodyStyle }
        if !vehicleDetails.engine.isEmpty { engine = vehicleDetails.engine }
        if !vehicleDetails.driveType.isEmpty { driveType = vehicleDetails.driveType }
        if !vehicleDetails.fuelType.isEmpty { fuelType = vehicleDetails.fuelType }
        if !vehicleDetails.transmission.isEmpty { transmission = vehicleDetails.transmission }
    }
}
