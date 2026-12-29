//
//  Compact.swift
//  MenuScores
//
//  Created by Daniyal Master on 2026-12-19.
//

import SwiftUI

struct CompactMenuBar: View {
    var body: some View {
        HStack(spacing: 6) {
            HStack {
                Text("TOR 3 - 2 MTL")
                    .contentTransition(.numericText(countsDown: false))
                    .font(.system(size: 13, weight: .semibold))
            }
        }
    }
}
