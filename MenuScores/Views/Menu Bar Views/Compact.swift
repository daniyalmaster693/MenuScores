//
//  Compact.swift
//  MenuScores
//
//  Created by Daniyal Master on 2026-12-19.
//

import SwiftUI

struct CompactMenuBar: View {
    @Binding var currentTitle: String

    var body: some View {
        HStack(spacing: 6) {
            HStack {
//                Text("TOR 3 - 2 MTL")
                Text(currentTitle)
                    .font(.system(size: 13, weight: .semibold))
            }
        }
    }
}
