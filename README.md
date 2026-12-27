# DC550 Smart Display — iOS starter project

This is a source starter for an iPhone app that presents app-specific, non-interactive content on an external display using the iOS 27 SwiftUI `sceneAccessory` API.

## Important scope

- Wired HDMI: supported by the app's external-display scene when the iPhone recognizes an external display through a compatible USB-C-to-HDMI adapter.
- AirPlay: the same external-display scene can be presented when the app is connected to an external display through AirPlay. The user selects an AirPlay receiver in Control Center.
- Dedicated Wi-Fi transport: **not implemented in this starter**. iPhone cannot send a private wireless video stream to the DC550 directly because the monitor has no Wi-Fi receiver. A separate receiver (computer/Raspberry Pi/embedded device) connected to DC550 HDMI IN and a sender/receiver transport must be developed and tested. Do not treat ordinary AirPlay as a custom Wi-Fi protocol.
- This app presents an independent app view, not a system-wide extended desktop and not arbitrary iPhone screen contents.
- The display accessory is non-interactive; controls remain on the iPhone.

## Requirements

- iOS 27 SDK / Xcode version that includes the iOS 27 SDK.
- iPhone running iOS 27.0 or later.
- Compatible USB-C to HDMI adapter/cable and DC550 HDMI input.
- For AirPlay: an AirPlay-compatible receiver connected to DC550 HDMI input.

## Build without owning a Mac

The iOS app still needs Apple's Xcode toolchain. You can edit the source on Windows/iPad, push it to a Git repository, and use a hosted macOS build machine. Xcode Cloud can build/test/distribute after the project has been configured in Xcode and connected to a repository; its initial setup normally requires access to Xcode on a Mac. A rented cloud Mac is the most direct no-owned-Mac route.

## Generate an Xcode project

Install XcodeGen on the cloud Mac, then run:

```bash
xcodegen generate
open DC550SmartDisplay.xcodeproj
```

Select your Apple developer signing team in Xcode, connect an iPhone, and build/run. For TestFlight distribution, configure the app record and signing in App Store Connect.

## Project files

- `project.yml` — XcodeGen project configuration.
- `DC550SmartDisplay/DC550SmartDisplayApp.swift` — app entry.
- `DC550SmartDisplay/ContentView.swift` — iPhone controls and accessory registration.
- `DC550SmartDisplay/ExternalDashboard.swift` — external display content.

## First hardware test

1. Connect iPhone USB-C to a known-good USB-C-to-HDMI adapter.
2. Connect HDMI to the DC550's HDMI IN (not HDMI OUT).
3. Power the monitor and select the correct HDMI input.
4. Launch the app and leave “Enable DC550 external view” on.
5. Confirm the independent dashboard appears on DC550 while controls remain on iPhone.
6. Repeat with an AirPlay receiver connected to the monitor.

## Known limitations

This is a minimal starter, not a verified production build. It has not been compiled against your exact device/SDK or physically tested with your DC550. It does not yet include custom Wi-Fi streaming, photo/video playback, camera capture, waveform, false color, focus peaking, or HDMI hot-plug diagnostics. Those require separate implementation and hardware testing.
