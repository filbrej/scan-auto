import SwiftUI

struct DetailGrid: View {
    let listing: CarListingDraft
    let photoCount: Int

    var body: some View {
        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: Spacing.xs) {
            DetailPill(label: "Mileage", value: listing.mileage)
            DetailPill(label: "Fuel", value: listing.fuelType)
            DetailPill(label: "Transmission", value: listing.transmission)
            DetailPill(label: "Trim", value: listing.trim)
            DetailPill(label: "Body", value: listing.bodyStyle)
            DetailPill(label: "Drive", value: listing.driveType)
            DetailPill(label: "Engine", value: listing.engine)
            DetailPill(label: "Photos", value: "\(photoCount)")
        }
    }
}

struct DetailPill: View {
    let label: String
    let value: String

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.xs) {
            Text(label)
                .font(.caption)
                .foregroundStyle(Color.mutedText)
            Text(value.isEmpty ? "Not available" : value)
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(.white)
                .lineLimit(1)
                .minimumScaleFactor(0.8)
        }
        .padding(Spacing.sm)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.panel, in: RoundedRectangle(cornerRadius: 8))
    }
}

struct SummaryRow: View {
    let label: String
    let value: String

    var body: some View {
        HStack(alignment: .firstTextBaseline) {
            Text(label)
                .foregroundStyle(Color.mutedText)
            Spacer()
            Text(value)
                .fontWeight(.semibold)
                .foregroundStyle(.white)
                .lineLimit(1)
                .minimumScaleFactor(0.75)
        }
    }
}
