import SwiftUI

struct ContentView: View {
    @State private var externalDisplayEnabled = true
    @State private var headline = "DC550 SMART DISPLAY"
    @State private var subtitle = "Independent content for your monitor"
    @State private var showClock = true

    var body: some View {
        NavigationStack {
            Form {
                Section("External display") {
                    Toggle("Enable DC550 external view",
                           isOn: $externalDisplayEnabled)
                    Text("Connect the iPhone to the monitor by USB-C to HDMI, or select an AirPlay receiver from Control Center.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }

                Section("Content shown on DC550") {
                    TextField("Headline", text: $headline)
                    TextField("Subtitle", text: $subtitle)
                    Toggle("Show clock", isOn: $showClock)
                }

                Section("Connection guide") {
                    Label("Wired: USB-C → HDMI → DC550 HDMI IN",
                          systemImage: "cable.connector")
                    Label("AirPlay: Control Center → Screen Mirroring",
                          systemImage: "airplayvideo")
                    Text("The DC550 is an HDMI monitor, not a Wi-Fi receiver. Wireless use requires an AirPlay-capable HDMI receiver or a separate Wi-Fi receiver device.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }

                Section("About this build") {
                    LabeledContent("Target", value: "iOS 27.0+")
                    LabeledContent("Monitor canvas", value: "16:9")
                    LabeledContent("Status", value: "Prototype")
                }
            }
            .navigationTitle("DC550 Smart Display")
        }
        .preferredColorScheme(.dark)
        .sceneAccessory {
            ExternalNonInteractiveAccessory(
                isEnabled: $externalDisplayEnabled
            ) {
                ExternalDashboard(
                    headline: headline,
                    subtitle: subtitle,
                    showClock: showClock
                )
            }
        }
    }
}
