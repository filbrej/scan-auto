import Foundation

enum VINDecodeError: LocalizedError {
    case invalidVIN
    case invalidResponse
    case noVehicleDetails

    var errorDescription: String? {
        switch self {
        case .invalidVIN:
            "Enter a valid 17-character VIN before decoding."
        case .invalidResponse:
            "The VIN decoder returned an unexpected response."
        case .noVehicleDetails:
            "No vehicle details were found for this VIN."
        }
    }
}

struct NHTSAVINDecoderService {
    func decode(vin: String) async throws -> VehicleDetails {
        let normalizedVIN = vin.trimmingCharacters(in: .whitespacesAndNewlines).uppercased()
        guard normalizedVIN.count == 17 else { throw VINDecodeError.invalidVIN }

        var components = URLComponents()
        components.scheme = "https"
        components.host = "vpic.nhtsa.dot.gov"
        components.path = "/api/vehicles/DecodeVinValuesExtended/\(normalizedVIN)"
        components.queryItems = [URLQueryItem(name: "format", value: "json")]

        guard let url = components.url else { throw VINDecodeError.invalidVIN }

        let (data, response) = try await URLSession.shared.data(from: url)
        guard let httpResponse = response as? HTTPURLResponse,
              (200..<300).contains(httpResponse.statusCode) else {
            throw VINDecodeError.invalidResponse
        }

        let decodedResponse = try JSONDecoder().decode(NHTSAVINDecodeResponse.self, from: data)
        guard let result = decodedResponse.results.first else {
            throw VINDecodeError.noVehicleDetails
        }

        let details = result.vehicleDetails(vin: normalizedVIN)
        guard details.hasCoreDetails else { throw VINDecodeError.noVehicleDetails }
        return details
    }
}

private struct NHTSAVINDecodeResponse: Decodable {
    let results: [NHTSAVINDecodeResult]

    enum CodingKeys: String, CodingKey {
        case results = "Results"
    }
}

private struct NHTSAVINDecodeResult: Decodable {
    let make: String?
    let model: String?
    let modelYear: String?
    let trim: String?
    let bodyClass: String?
    let vehicleType: String?
    let fuelTypePrimary: String?
    let transmissionStyle: String?
    let driveType: String?
    let engineModel: String?
    let displacementL: String?
    let engineCylinders: String?
    let errorCode: String?
    let errorText: String?

    enum CodingKeys: String, CodingKey {
        case make = "Make"
        case model = "Model"
        case modelYear = "ModelYear"
        case trim = "Trim"
        case bodyClass = "BodyClass"
        case vehicleType = "VehicleType"
        case fuelTypePrimary = "FuelTypePrimary"
        case transmissionStyle = "TransmissionStyle"
        case driveType = "DriveType"
        case engineModel = "EngineModel"
        case displacementL = "DisplacementL"
        case engineCylinders = "EngineCylinders"
        case errorCode = "ErrorCode"
        case errorText = "ErrorText"
    }

    func vehicleDetails(vin: String) -> VehicleDetails {
        VehicleDetails(
            vin: vin,
            year: clean(modelYear),
            make: clean(make),
            model: clean(model),
            trim: clean(trim),
            bodyStyle: clean(bodyClass),
            vehicleType: clean(vehicleType),
            fuelType: clean(fuelTypePrimary),
            transmission: clean(transmissionStyle),
            driveType: clean(driveType),
            engine: engineDescription
        )
    }

    private var engineDescription: String {
        [clean(displacementL).isEmpty ? "" : "\(clean(displacementL))L", clean(engineCylinders).isEmpty ? "" : "\(clean(engineCylinders)) cyl", clean(engineModel)]
            .filter { !$0.isEmpty }
            .joined(separator: " ")
    }

    private func clean(_ value: String?) -> String {
        guard let value else { return "" }
        let trimmed = value.trimmingCharacters(in: .whitespacesAndNewlines)
        if trimmed.lowercased() == "not applicable" || trimmed.lowercased() == "null" {
            return ""
        }
        return trimmed
    }
}
