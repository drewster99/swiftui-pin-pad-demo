//
//  ContentView.swift
//  swiftui-pin-pad-demo
//
//  Created by Andrew Benson on 11/8/25.
//

import SwiftUI
import swiftui_pin_pad

struct ContentView: View {
    @State private var showBackground: Bool = false
    @State private var isUnlocked: Bool = false
    @State private var pin: String = ""

    var mainContent: some View {
        SwiftUIPINPad(requiredLength: 5, pin: $pin) {
            Text("Enter a PIN or something")
        } onPINComplete: { pin in
            if pin == "12345" {
                isUnlocked = true
                return .clearPIN
            } else {
                return .indicateInvalidPIN
            }
        }
    }

    var body: some View {
        VStack {
            HStack {
                Button {
                    pin = ""
                } label: {
                    Text("reset")
                }
                Spacer()
                Toggle(isOn: $showBackground) {
                    Text("Show background")
                }
            }
            Spacer()
            if isUnlocked {
                UnlockedView()
                Spacer()
                HStack {
                    Spacer()
                    Button {
                        isUnlocked = false
                    } label: {
                        Text("Reset")
                    }
                    .buttonStyle(.borderedProminent)
                }
                .padding()
            } else {
                mainContent
            }
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(
            LinearGradient(
                gradient: Gradient(
                    colors: backgroundColors
                ),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            ),
            ignoresSafeAreaEdges: .all
        )
    }

    private var backgroundColors: [Color] {
        guard showBackground else {
            return []
        }
        return [.red, .orange, .yellow, .green, .blue, .purple]
    }
}

struct UnlockedView: View {

    var body: some View {
        VStack(spacing: 50) {
            Text("Unlocked!")
                .font(.title)
                .fontWeight(.semibold)

            Image(systemName: "face.smiling")
                .resizable()
                .scaledToFit()
                .frame(width: 300)
                .symbolEffect(.bounce, options: .default, isActive: true)
        }
    }
}
#Preview {
    ContentView()
}
