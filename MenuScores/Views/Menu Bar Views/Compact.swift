//
//  Compact.swift
//  MenuScores
//
//  Created by Daniyal Master on 2026-12-19.
//

import SwiftUI

struct CompactMenuBar: View {
    @Binding var menubarTitle: String

    var body: some View {
        HStack(spacing: 6) {
            HStack {
                Text(menubarTitle)
                    .font(.system(size: 13, weight: .semibold))
            }
        }
    }
}
