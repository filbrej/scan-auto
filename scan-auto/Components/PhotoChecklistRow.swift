import PhotosUI
import SwiftUI

struct PhotoChecklistRow: View {
    let step: PhotoStep
    let photo: VehiclePhoto?
    let onCapture: () -> Void
    let onImport: (PhotosPickerItem?) -> Void

    var body: some View {
        HStack(spacing: Spacing.md) {
            ZStack {
                RoundedRectangle(cornerRadius: 8)
                    .fill(Color.panel)
                    .frame(width: 74, height: 74)

                if let photo {
                    Image(uiImage: photo.image)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 74, height: 74)
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                } else {
                    Image(systemName: step.icon)
                        .font(.title2)
                        .foregroundStyle(Color.mutedText)
                }
            }

            VStack(alignment: .leading, spacing: Spacing.xs) {
                Text(step.title)
                    .font(.headline)
                    .foregroundStyle(.white)
                Text(step.hint)
                    .font(.caption)
                    .foregroundStyle(Color.mutedText)
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: Spacing.xs)

            VStack(spacing: Spacing.xs) {
                Button(action: onCapture) {
                    Image(systemName: "camera.fill")
                        .frame(width: 34, height: 30)
                }
                .buttonStyle(IconButtonStyle())

                PhotosPicker(
                    selection: Binding<PhotosPickerItem?>(
                        get: { nil },
                        set: { onImport($0) }
                    ),
                    matching: .images
                ) {
                    Image(systemName: "photo.on.rectangle")
                        .frame(width: 34, height: 30)
                }
                .buttonStyle(IconButtonStyle())
            }
        }
        .padding(Spacing.sm)
        .background(Color.card, in: RoundedRectangle(cornerRadius: 8))
    }
}
