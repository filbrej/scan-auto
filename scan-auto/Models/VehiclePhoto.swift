import UIKit

struct VehiclePhoto: Identifiable {
    let id = UUID()
    let step: PhotoStep
    let image: UIImage
}
