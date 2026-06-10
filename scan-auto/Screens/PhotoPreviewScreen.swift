import SwiftUI

extension ContentView {
    func photoPreviewScreen(photoID: UUID) -> some View {
        FlowScreen {
            VStack(alignment: .leading, spacing: Spacing.md) {
                if let photo = capturedPhotos.first(where: { $0.id == photoID }) {
                    photoPreviewStepTitle(for: photo)

                    Spacer(minLength: 0)

                    Image(uiImage: photo.image)
                        .resizable()
                        .scaledToFit()
                        .frame(maxWidth: .infinity)
                        .clipShape(RoundedRectangle(cornerRadius: 8))

                    Spacer(minLength: 0)
                } else {
                    ContentUnavailableView("Photo Unavailable", systemImage: "photo", description: Text("This photo is no longer attached to the listing."))
                        .foregroundStyle(.white)
                }
            }
        }
    }

    func photoPreviewStepTitle(for photo: VehiclePhoto) -> some View {
        StepTitle(number: 4, title: photo.step.title, subtitle: photo.step.hint)
    }
}
