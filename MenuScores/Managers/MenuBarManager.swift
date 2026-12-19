//
//  MenuBarManager.swift
//  MenuScores
//
//  Created by Daniyal Master on 2026-12-19.
//

import AppKit
import SwiftUI

@MainActor
class MenuBarManager {
    static let shared = MenuBarManager()

    private init() {}

    private let compactSize = NSSize(width: 120, height: 26)

    private let panelSpacing: CGFloat = 6

    private var statusItem: NSStatusItem!
    private var compactHostingView: NSHostingView<CompactMenuBar>?

    func show() {
        guard statusItem == nil else { return }

        let item = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
        guard let button = item.button else { return }

        let hostingView = NSHostingView(rootView: CompactMenuBar())
        hostingView.translatesAutoresizingMaskIntoConstraints = false
        hostingView.wantsLayer = true
        hostingView.layer?.backgroundColor = NSColor.clear.cgColor
        hostingView.setContentHuggingPriority(.required, for: .horizontal)
        hostingView.setContentCompressionResistancePriority(.required, for: .horizontal)

        button.title = ""
        button.image = nil
        button.wantsLayer = true
        button.layer?.backgroundColor = NSColor.clear.cgColor

        button.target = self
        button.action = #selector(toggleExpandedView(_:))
        button.sendAction(on: [.leftMouseUp])

        button.addSubview(hostingView)

        NSLayoutConstraint.activate([
            hostingView.leadingAnchor.constraint(equalTo: button.leadingAnchor),
            hostingView.trailingAnchor.constraint(equalTo: button.trailingAnchor),
            hostingView.topAnchor.constraint(equalTo: button.topAnchor),
            hostingView.bottomAnchor.constraint(equalTo: button.bottomAnchor)
        ])

        statusItem = item
        compactHostingView = hostingView
    }

    @objc private func toggleExpandedView(_ sender: NSStatusBarButton) {
        let menu = NSMenu()

        let item = NSMenuItem()

        let hosting = NSHostingView(
            rootView: DetailedMenuBar()
        )

        hosting.frame = NSRect(
            x: 0,
            y: 0,
            width: 300,
            height: 120
        )

        item.view = hosting

        menu.addItem(item)

        statusItem.menu = menu
        statusItem.button?.performClick(nil)
    }
}
