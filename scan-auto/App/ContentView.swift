//
//  ContentView.swift
//  scan-auto
//
//  Created by Filip Brej on 6/8/26.
//

import SwiftUI

struct ContentView: View {
    @State var path: [Route] = []
    @State var vin = ""
    @State var listing = CarListingDraft()
    @State var capturedPhotos: [VehiclePhoto] = []
    @State var activePhotoStep: PhotoStep?
    @State var showingCamera = false
    @State var showingVINScanner = false
    @State var vinScanError: String?
    @State var decodedVehicleDetails: VehicleDetails?
    @State var vinDecodeStatus: VINDecodeStatus = .idle
    @State var lastDecodedVIN = ""

    var body: some View {
        NavigationStack(path: $path) {
            chrome {
                welcomeScreen
            }
            .navigationDestination(for: Route.self) { route in
                chrome {
                    routeView(for: route)
                }
            }
        }
        .tint(.lime)
        .sheet(isPresented: $showingCamera) {
            CameraCaptureView { image in
                guard let activePhotoStep else { return }
                capturedPhotos.removeAll { $0.step == activePhotoStep }
                capturedPhotos.append(VehiclePhoto(step: activePhotoStep, image: image))
                self.activePhotoStep = nil
            }
            .ignoresSafeArea()
        }
        .sheet(isPresented: $showingVINScanner) {
            VINScannerView { scannedVIN in
                vin = scannedVIN
                vinScanError = nil
                showingVINScanner = false
                Task { await decodeCurrentVIN() }
            } onCancel: {
                showingVINScanner = false
            } onError: { message in
                vinScanError = message
            }
            .ignoresSafeArea()
        }
    }

    @ViewBuilder
    func chrome<Content: View>(@ViewBuilder content: () -> Content) -> some View {
        ZStack {
            Color.background.ignoresSafeArea()

            VStack(spacing: 0) {
                appHeader
                content()
            }
            .safeAreaPadding(.top, Spacing.lg)
        }
        .toolbarBackground(Color.background, for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
        .toolbarColorScheme(.dark, for: .navigationBar)
        .navigationBarTitleDisplayMode(.inline)
        .keyboardDoneToolbar()
        .dismissKeyboardOnTap()
    }

    @ViewBuilder
    func routeView(for route: Route) -> some View {
        switch route {
        case .vin:
            vinScreen
        case .photos:
            photosScreen
        case .listing:
            listingDetailsScreen
        case .preview:
            reviewListingScreen
        case .published:
            publishedScreen
        case .photoPreview(let photoID):
            photoPreviewScreen(photoID: photoID)
        }
    }
}

#Preview {
    ContentView()
}
