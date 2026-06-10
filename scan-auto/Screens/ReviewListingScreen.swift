import SwiftUI

extension ContentView {
    var reviewListingScreen: some View {
        FlowScreen {
            VStack(alignment: .leading, spacing: Spacing.md) {
                ScrollView {
                    reviewListingStepTitle

                    VStack(alignment: .leading, spacing: Spacing.md) {
                        photoCarousel

                        VStack(alignment: .leading, spacing: Spacing.xs) {
                            Text(listingTitle)
                                .font(.title2.weight(.bold))
                                .foregroundStyle(.white)
                            Text(listing.askingPrice)
                                .font(.title3.weight(.bold))
                                .foregroundStyle(Color.lime)
                            Text("VIN: \(vin)")
                                .font(.caption.monospaced())
                                .foregroundStyle(Color.mutedText)
                        }

                        DetailGrid(listing: listing, photoCount: capturedPhotos.count)

                        Text(listing.description)
                            .font(.body)
                            .foregroundStyle(Color.secondaryText)
                            .lineSpacing(4)
                    }
                    .padding(Spacing.md)
                    .background(Color.card, in: RoundedRectangle(cornerRadius: 8))
                    .padding(.bottom, Spacing.xs)
                }
                .scrollDismissesKeyboard(.interactively)

                HStack(spacing: Spacing.sm) {
                    Button {
                        path.append(.listing)
                    } label: {
                        Label("Edit", systemImage: "pencil")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(SecondaryButtonStyle())

                    PrimaryButton(title: "Mock Publish", icon: "paperplane.fill") {
                        path.append(.published)
                    }
                }
            }
        }
    }

    var reviewListingStepTitle: some View {
        StepTitle(number: 4, title: "Review Listing", subtitle: "Swipe through photos and tap any image to preview it full screen.")
    }

    var photoCarousel: some View {
        Group {
            if capturedPhotos.isEmpty {
                RoundedRectangle(cornerRadius: 8)
                    .fill(Color.panel)
                    .frame(height: 210)
                    .overlay {
                        Image(systemName: "car.fill")
                            .font(.largeTitle)
                            .foregroundStyle(Color.mutedText)
                    }
            } else {
                ScrollView(.horizontal, showsIndicators: false) {
                    LazyHStack(spacing: Spacing.sm) {
                        ForEach(capturedPhotos) { photo in
                            Button {
                                path.append(.photoPreview(photo.id))
                            } label: {
                                ZStack(alignment: .bottomLeading) {
                                    Image(uiImage: photo.image)
                                        .resizable()
                                        .scaledToFill()
                                        .frame(width: 280, height: 210)
                                        .clipShape(RoundedRectangle(cornerRadius: 8))

                                    Text(photo.step.title)
                                        .font(.caption.weight(.semibold))
                                        .foregroundStyle(.white)
                                        .padding(.horizontal, Spacing.xs)
                                        .padding(.vertical, Spacing.xs)
                                        .background(.black.opacity(0.55), in: Capsule())
                                        .padding(Spacing.xs)
                                }
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .scrollTargetLayout()
                }
                .scrollTargetBehavior(.viewAligned)
            }
        }
    }
}
