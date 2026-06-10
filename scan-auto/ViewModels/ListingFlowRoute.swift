import Foundation

enum Route: Hashable {
    case vin
    case photos
    case listing
    case preview
    case published
    case photoPreview(UUID)

    var flowStep: FlowStep {
        switch self {
        case .vin:
            .vin
        case .photos:
            .photos
        case .listing:
            .listing
        case .preview, .photoPreview:
            .preview
        case .published:
            .published
        }
    }
}

enum FlowStep: Int, CaseIterable {
    case welcome
    case vin
    case photos
    case listing
    case preview
    case published

    var progress: Double {
        Double(rawValue + 1) / Double(Self.allCases.count)
    }
}
