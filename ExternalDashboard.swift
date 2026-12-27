import SwiftUI

struct ExternalDashboard: View {
    let headline: String
    let subtitle: String
    let showClock: Bool

    var body: some View {
        GeometryReader { proxy in
            ZStack {
                Color.black.ignoresSafeArea()

                VStack(spacing: 0) {
                    HStack {
                        Text("VILTROX  /  DC550 PRO II")
                            .font(.system(size: 18, weight: .semibold,
                                          design: .rounded))
                            .tracking(2)
                        Spacer()
                        if showClock {
                            TimelineView(.periodic(from: .now, by: 1)) { context in
                                Text(context.date.formatted(date: .omitted,
                                                            time: .shortened))
                                    .monospacedDigit()
                            }
                            .font(.system(size: 20, weight: .medium))
                        }
                    }
                    .foregroundStyle(.white.opacity(0.8))

                    Spacer()

                    Image(systemName: "display")
                        .font(.system(size: min(proxy.size.height * 0.20, 110)))
                        .foregroundStyle(.white.opacity(0.9))
                        .padding(.bottom, 24)

                    Text(headline.isEmpty ? "DC550 SMART DISPLAY" : headline)
                        .font(.system(size: min(proxy.size.width * 0.035, 42),
                                      weight: .bold, design: .rounded))
                        .multilineTextAlignment(.center)
                        .foregroundStyle(.white)
                        .lineLimit(2)

                    Text(subtitle)
                        .font(.system(size: min(proxy.size.width * 0.020, 24)))
                        .foregroundStyle(.white.opacity(0.65))
                        .padding(.top, 12)

                    Spacer()

                    HStack {
                        Text("EXTERNAL DISPLAY")
                        Spacer()
                        Text("16:9  •  1080P CANVAS")
                    }
                    .font(.system(size: 14, weight: .medium))
                    .tracking(1.5)
                    .foregroundStyle(.white.opacity(0.45))
                }
                .padding(.horizontal, proxy.size.width * 0.055)
                .padding(.vertical, proxy.size.height * 0.06)
            }
            .frame(width: proxy.size.width, height: proxy.size.height)
        }
        .background(Color.black)
        .preferredColorScheme(.dark)
    }
}
