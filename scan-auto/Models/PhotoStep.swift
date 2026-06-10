import Foundation

enum PhotoStep: String, CaseIterable, Identifiable {
    case front
    case rear
    case driverSide
    case passengerSide
    case interior
    case odometer
    case vinPlate
    case damage

    var id: String { rawValue }

    var title: String {
        switch self {
        case .front: "Front exterior"
        case .rear: "Rear exterior"
        case .driverSide: "Driver side"
        case .passengerSide: "Passenger side"
        case .interior: "Interior"
        case .odometer: "Odometer"
        case .vinPlate: "VIN plate"
        case .damage: "Damage or details"
        }
    }

    var hint: String {
        switch self {
        case .front: "Park straight and capture the full front."
        case .rear: "Show lights, trunk, and bumper clearly."
        case .driverSide: "Capture the full side profile."
        case .passengerSide: "Capture the opposite side profile."
        case .interior: "Show dashboard, seats, and center console."
        case .odometer: "Make mileage readable."
        case .vinPlate: "Capture the VIN label or windshield plate."
        case .damage: "Document scratches, dents, wheels, or service details."
        }
    }

    var icon: String {
        switch self {
        case .front, .rear, .driverSide, .passengerSide: "car.fill"
        case .interior: "steeringwheel"
        case .odometer: "gauge.with.dots.needle.67percent"
        case .vinPlate: "barcode"
        case .damage: "exclamationmark.triangle.fill"
        }
    }
}
