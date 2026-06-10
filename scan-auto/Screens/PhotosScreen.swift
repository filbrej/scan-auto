import SwiftUI

extension ContentView {
    var photosScreen: some View {
        FlowScreen {
            VStack(alignment: .leading, spacing: Spacing.md) {
                ScrollView {
                    photosStepTitle

                    HStack {
                        Label("\(completedPhotoCount)/\(PhotoStep.allCases.count) complete", systemImage: "checkmark.circle.fill")
                            .font(.subheadline.weight(.semibold))
                            .foregroundStyle(Color.lime)
                        Spacer()
                    }
                    .padding(.vertical, Spacing.md)
                    
                    LazyVStack(spacing: Spacing.sm) {
                        ForEach(PhotoStep.allCases) { step in
                            PhotoChecklistRow(
                                step: step,
                                photo: capturedPhotos.first { $0.step == step },
                                onCapture: {
                                    activePhotoStep = step
                                    showingCamera = true
                                },
                                onImport: { item in
                                    guard let item else { return }
                                    Task { await importPhoto(item, for: step) }
                                }
                            )
                        }
                    }
                    .padding(.bottom, Spacing.xs)
                }
                .scrollDismissesKeyboard(.interactively)

                PrimaryButton(title: "Create Listing Draft", icon: "doc.text.fill", isDisabled: completedPhotoCount == 0) {
                    hydrateListingFromVIN()
                    path.append(.listing)
                }
            }
        }
    }

    var photosStepTitle: some View {
        StepTitle(number: 2, title: "Vehicle Photos", subtitle: "Capture each required angle or choose an existing image from the photo library.")
    }
}
