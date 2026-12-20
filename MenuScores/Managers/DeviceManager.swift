//
//  DeviceManager.swift
//  MenuScores
//
//  Created by Daniyal Master on 2026-12-20.
//

import AppKit

@MainActor
final class DeviceManager: ObservableObject {
    static let shared = DeviceManager()

    @Published private(set) var hasNotch = false

    var displayName: String {
        hasNotch ? "Notch" : "Island"
    }

    private init() {}

    func detectDevice() {
        hasNotch = NSScreen.screens.contains {
            $0.safeAreaInsets.top > 0
        }
    }
}
