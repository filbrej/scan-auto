import SwiftUI

struct FlowScreen<Content: View>: View {
    @ViewBuilder var content: Content

    var body: some View {
        content
            .padding(.horizontal, Spacing.md)
            .padding(.top, Spacing.sm)
            .padding(.bottom, Spacing.lg)
    }
}

struct StepTitle: View {
    let number: Int
    let title: String
    let subtitle: String

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.xs) {
            HStack(spacing: Spacing.xs) {
                Text("\(number)")
                    .font(.subheadline.weight(.bold))
                    .foregroundStyle(Color.ink)
                    .frame(width: 30, height: 30)
                    .background(Color.lime, in: Circle())

                Text(title)
                    .font(.title.weight(.bold))
                    .foregroundStyle(.white)
            }

            Text(subtitle)
                .font(.body)
                .foregroundStyle(Color.secondaryText)
                .fixedSize(horizontal: false, vertical: true)
        }
    }
}
