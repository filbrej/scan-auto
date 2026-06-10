import VisionKit

enum VINExtractor {
    static func vin(from item: RecognizedItem) -> String? {
        switch item {
        case .barcode(let barcode):
            return vin(from: barcode.payloadStringValue ?? "")
        case .text(let text):
            return vin(from: text.transcript)
        default:
            return nil
        }
    }

    static func vin(from rawValue: String) -> String? {
        let normalized = rawValue
            .uppercased()
            .replacingOccurrences(of: "I", with: "1")
            .replacingOccurrences(of: "O", with: "0")
            .replacingOccurrences(of: "Q", with: "0")

        let allowedCharacters = Set("ABCDEFGHJKLMNPRSTUVWXYZ0123456789")
        let characters = Array(normalized)
        var candidate = ""

        for character in characters {
            if allowedCharacters.contains(character) {
                candidate.append(character)
                if candidate.count == 17, isValidVIN(candidate) {
                    return candidate
                }
                if candidate.count > 17 {
                    candidate.removeFirst(candidate.count - 17)
                }
            } else {
                candidate.removeAll(keepingCapacity: true)
            }
        }

        return nil
    }

    private static func isValidVIN(_ value: String) -> Bool {
        guard value.count == 17 else { return false }
        return value.range(of: #"^[A-HJ-NPR-Z0-9]{17}$"#, options: .regularExpression) != nil
    }
}
