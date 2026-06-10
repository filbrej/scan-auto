import SwiftUI
import UIKit

struct FormField: View {
    let title: String
    @Binding var text: String
    let placeholder: String
    var keyboardType: UIKeyboardType = .default

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.xs) {
            Text(title)
                .font(.caption.weight(.semibold))
                .foregroundStyle(Color.mutedText)

            ZStack(alignment: .leading) {
                if text.isEmpty {
                    Text(placeholder)
                        .foregroundStyle(Color.placeholderText)
                        .padding(.horizontal, Spacing.md)
                        .allowsHitTesting(false)
                }

                TextField("", text: $text)
                    .keyboardType(keyboardType)
                    .textInputAutocapitalization(.words)
                    .padding(Spacing.md)
                    .foregroundStyle(.white)
            }
            .background(Color.card, in: RoundedRectangle(cornerRadius: 8))
        }
    }
}
