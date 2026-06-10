import SwiftUI
import UIKit
import VisionKit

struct VINScannerView: UIViewControllerRepresentable {
    let onVINDetected: (String) -> Void
    let onCancel: () -> Void
    let onError: (String) -> Void

    static var isScannerAvailable: Bool {
        DataScannerViewController.isSupported && DataScannerViewController.isAvailable
    }

    func makeCoordinator() -> Coordinator {
        Coordinator(onVINDetected: onVINDetected, onCancel: onCancel, onError: onError)
    }

    func makeUIViewController(context: Context) -> VINScannerContainerViewController {
        let scanner = DataScannerViewController(
            recognizedDataTypes: [.barcode(), .text()],
            qualityLevel: .accurate,
            recognizesMultipleItems: true,
            isHighFrameRateTrackingEnabled: true,
            isPinchToZoomEnabled: true,
            isGuidanceEnabled: true,
            isHighlightingEnabled: true
        )
        scanner.delegate = context.coordinator

        let container = VINScannerContainerViewController(scanner: scanner, onCancel: onCancel)
        context.coordinator.scanner = scanner
        return container
    }

    func updateUIViewController(_ uiViewController: VINScannerContainerViewController, context: Context) { }

    final class Coordinator: NSObject, DataScannerViewControllerDelegate {
        let onVINDetected: (String) -> Void
        let onCancel: () -> Void
        let onError: (String) -> Void
        weak var scanner: DataScannerViewController?
        private var hasDetectedVIN = false

        init(onVINDetected: @escaping (String) -> Void, onCancel: @escaping () -> Void, onError: @escaping (String) -> Void) {
            self.onVINDetected = onVINDetected
            self.onCancel = onCancel
            self.onError = onError
        }

        func dataScanner(_ dataScanner: DataScannerViewController, didTapOn item: RecognizedItem) {
            process(items: [item])
        }

        func dataScanner(_ dataScanner: DataScannerViewController, didAdd addedItems: [RecognizedItem], allItems: [RecognizedItem]) {
            process(items: addedItems + allItems)
        }

        func dataScanner(_ dataScanner: DataScannerViewController, didUpdate updatedItems: [RecognizedItem], allItems: [RecognizedItem]) {
            process(items: updatedItems + allItems)
        }

        func dataScanner(_ dataScanner: DataScannerViewController, becameUnavailableWithError error: DataScannerViewController.ScanningUnavailable) {
            onError("VIN scanner became unavailable. Enter the VIN manually.")
        }

        private func process(items: [RecognizedItem]) {
            guard !hasDetectedVIN else { return }

            for item in items {
                if let vin = VINExtractor.vin(from: item) {
                    hasDetectedVIN = true
                    scanner?.stopScanning()
                    onVINDetected(vin)
                    return
                }
            }
        }
    }
}

final class VINScannerContainerViewController: UIViewController {
    private let scanner: DataScannerViewController
    private let onCancel: () -> Void

    init(scanner: DataScannerViewController, onCancel: @escaping () -> Void) {
        self.scanner = scanner
        self.onCancel = onCancel
        super.init(nibName: nil, bundle: nil)
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        nil
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .black

        addChild(scanner)
        view.addSubview(scanner.view)
        scanner.view.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            scanner.view.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scanner.view.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scanner.view.topAnchor.constraint(equalTo: view.topAnchor),
            scanner.view.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
        scanner.didMove(toParent: self)

        addCloseButton()
        addInstructionLabel()
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        try? scanner.startScanning()
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        scanner.stopScanning()
    }

    private func addCloseButton() {
        let closeButton = UIButton(type: .system)
        closeButton.setImage(UIImage(systemName: "xmark"), for: .normal)
        closeButton.tintColor = .white
        closeButton.backgroundColor = UIColor.black.withAlphaComponent(0.55)
        closeButton.layer.cornerRadius = 22
        closeButton.addTarget(self, action: #selector(cancel), for: .touchUpInside)
        view.addSubview(closeButton)
        closeButton.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            closeButton.widthAnchor.constraint(equalToConstant: 44),
            closeButton.heightAnchor.constraint(equalToConstant: 44),
            closeButton.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: Spacing.md),
            closeButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: Spacing.md)
        ])
    }

    private func addInstructionLabel() {
        let instructionLabel = UILabel()
        instructionLabel.text = "Scan VIN barcode or printed VIN"
        instructionLabel.textColor = .white
        instructionLabel.font = .systemFont(ofSize: 17, weight: .semibold)
        instructionLabel.textAlignment = .center
        instructionLabel.backgroundColor = UIColor.black.withAlphaComponent(0.55)
        instructionLabel.layer.cornerRadius = 8
        instructionLabel.clipsToBounds = true
        view.addSubview(instructionLabel)
        instructionLabel.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            instructionLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            instructionLabel.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -Spacing.xl),
            instructionLabel.leadingAnchor.constraint(greaterThanOrEqualTo: view.leadingAnchor, constant: Spacing.lg),
            instructionLabel.trailingAnchor.constraint(lessThanOrEqualTo: view.trailingAnchor, constant: -Spacing.lg),
            instructionLabel.heightAnchor.constraint(equalToConstant: 42)
        ])
    }

    @objc private func cancel() {
        onCancel()
    }
}
