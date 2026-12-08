import SwiftUI

public struct InterviewTrainerIcon: View {
    private let size: CGFloat

    public init(size: CGFloat = 96) {
        self.size = size
    }

    public var body: some View {
        let scale = size / 96

        ZStack {
            RoundedRectangle(cornerRadius: 14 * scale)
                .fill(.white)
                .shadow(color: .black.opacity(0.12), radius: 8 * scale, x: 0, y: 4 * scale)

            RoundedRectangle(cornerRadius: 12 * scale)
                .fill(Color(red: 0.97, green: 0.98, blue: 1.0))
                .frame(width: 72 * scale, height: 72 * scale)

            Image(systemName: "bubble.left")
                .font(.system(size: 43 * scale, weight: .medium))
                .foregroundStyle(Color(red: 0.10, green: 0.56, blue: 0.91))
                .overlay {
                    Image(systemName: "chevron.left.forwardslash.chevron.right")
                        .font(.system(size: 16 * scale, weight: .bold))
                        .foregroundStyle(Color(red: 0.10, green: 0.56, blue: 0.91))
                }
        }
        .frame(width: size, height: size)
        .accessibilityHidden(true)
    }
}
