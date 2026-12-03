import SwiftUI

public struct HomeView: View {
    private let viewModel: HomeViewModel

    public init(onStartPractice: @escaping () -> Void) {
        viewModel = HomeViewModel(onStartPractice: onStartPractice)
    }

    public var body: some View {
        ZStack {
            Color(red: 0.965, green: 0.973, blue: 0.992)
                .ignoresSafeArea()

            VStack(spacing: 0) {
                appIcon
                    .padding(.top, 28)

                Text(HomeStrings.Home.brand)
                    .font(.system(size: 18, weight: .bold))
                    .foregroundStyle(Color(red: 0.04, green: 0.35, blue: 0.70))
                    .padding(.top, 24)

                Text(HomeStrings.Home.headline)
                    .font(.system(size: 34, weight: .bold))
                    .foregroundStyle(Color(red: 0.08, green: 0.14, blue: 0.22))
                    .multilineTextAlignment(.center)
                    .lineSpacing(2)
                    .fixedSize(horizontal: false, vertical: true)
                    .padding(.horizontal, 24)
                    .padding(.top, 20)

                Text(HomeStrings.Home.description)
                    .font(.system(size: 16))
                    .foregroundStyle(Color(red: 0.23, green: 0.27, blue: 0.33))
                    .multilineTextAlignment(.center)
                    .lineSpacing(3)
                    .fixedSize(horizontal: false, vertical: true)
                    .padding(.horizontal, 30)
                    .padding(.top, 16)

                Button {
                    viewModel.startPractice()
                } label: {
                    HStack(spacing: 10) {
                        Text(HomeStrings.Home.startPractice)
                            .font(.system(size: 16, weight: .bold))
                        Image(systemName: "arrow.right")
                            .font(.system(size: 16, weight: .semibold))
                    }
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 53)
                    .background(Color(red: 0.02, green: 0.34, blue: 0.71))
                    .clipShape(RoundedRectangle(cornerRadius: 13))
                }
                .buttonStyle(.plain)
                .padding(.horizontal, 24)
                .padding(.top, 48)

                Spacer(minLength: 0)
            }
        }
        .navigationTitle(HomeStrings.Home.Navigation.title)
        .navigationBarTitleDisplayMode(.inline)
    }

    private var appIcon: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 14)
                .fill(.white)
                .shadow(color: .black.opacity(0.12), radius: 8, x: 0, y: 4)

            RoundedRectangle(cornerRadius: 12)
                .fill(Color(red: 0.97, green: 0.98, blue: 1.0))
                .frame(width: 72, height: 72)

            Image(systemName: "bubble.left")
                .font(.system(size: 43, weight: .medium))
                .foregroundStyle(Color(red: 0.10, green: 0.56, blue: 0.91))
                .overlay {
                    Image(systemName: "chevron.left.forwardslash.chevron.right")
                        .font(.system(size: 16, weight: .bold))
                        .foregroundStyle(Color(red: 0.10, green: 0.56, blue: 0.91))
                }
        }
        .frame(width: 96, height: 96)
        .accessibilityHidden(true)
    }
}
