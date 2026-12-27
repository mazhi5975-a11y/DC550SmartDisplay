import SwiftUI

struct ContentView: View {
    @State private var isConnected = false

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                Image(systemName: "display")
                    .font(.system(size: 64))
                    .foregroundStyle(.blue)

                Text("DC550 Smart Display")
                    .font(.title)
                    .bold()

                Text("Viltrox DC550 Pro II")
                    .font(.headline)

                Text(isConnected ? "设备已连接" : "等待连接显示器")
                    .foregroundStyle(isConnected ? .green : .secondary)

                Button(isConnected ? "断开连接" : "检测外接显示器") {
                    isConnected.toggle()
                }
                .buttonStyle(.borderedProminent)

                Spacer()

                Text("DC550SmartDisplay")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .padding()
            .navigationTitle("智能副屏")
        }
    }
}