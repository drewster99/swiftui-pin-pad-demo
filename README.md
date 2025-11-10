# SwiftUI PIN Pad Demo

![Platform](https://img.shields.io/badge/platform-iOS%2018%2B%20%7C%20macOS%2015%2B-blue)
![Swift](https://img.shields.io/badge/swift-6.0-orange)
![License](https://img.shields.io/github/license/drewster99/swiftui-pin-pad-demo)

A demonstration app showing how to use the [SwiftUI PIN Pad](https://github.com/drewster99/swiftui-pin-pad) package.

<img src="screenshots/swiftui-pin-pad-demo.gif" width="402" alt="Demo App in Action">

## What It Demonstrates

This demo shows:
- Basic PIN entry with validation (try PIN: `12345`)
- Handling correct vs. incorrect PIN entries
- Using `.clearPIN` and `.indicateInvalidPIN` return values
- Simple state management to show/hide content based on authentication
- Optional background gradient toggle

## Running the Demo

1. Clone this repository
2. Open `swiftui-pin-pad-demo.xcodeproj` in Xcode
3. Build and run (⌘R)
4. Enter PIN `12345` to unlock

## Key Code

The core implementation in `ContentView.swift`:

```swift
SwiftUIPINPad(requiredLength: 5) {
    Text("Enter a PIN or something")
} onPINComplete: { pin in
    if pin == "12345" {
        isUnlocked = true
        return .clearPIN
    } else {
        return .indicateInvalidPIN
    }
}
```

## Requirements

- iOS 18+ / macOS 15+
- Xcode 16+

## License

MIT License

## Copyright & Credits

Written by Andrew Benson
Copyright (C) 2025 Nuclear Cyborg Corp
