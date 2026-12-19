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
                AsyncImage(
                    url: URL(string:
                        "https://a.espncdn.com/i/teamlogos/nhl/500-dark/scoreboard/tor.png"
                    )
                ) { phase in
                    if let image = phase.image {
                        image
                            .resizable()
                            .interpolation(.high)
                            .scaledToFit()
                            .transition(.opacity)
                            .frame(width: 15, height: 15)
                    } else {
                        Color.clear
                            .transition(.opacity)
                            .frame(width: 15, height: 15)
                    }
                }

                Text("1")
                    .contentTransition(.numericText(countsDown: false))
                    .font(.system(size: 13, weight: .semibold))
            }

            HStack {
                Text("2")
                    .contentTransition(.numericText(countsDown: false))
                    .font(.system(size: 13, weight: .semibold))

                AsyncImage(
                    url: URL(string:
                        "https://a.espncdn.com/i/teamlogos/nhl/500/scoreboard/nj.png"
                    )
                ) { phase in
                    if let image = phase.image {
                        image
                            .resizable()
                            .interpolation(.high)
                            .scaledToFit()
                            .transition(.opacity)
                            .frame(width: 15, height: 15)
                    } else {
                        Color.clear
                            .transition(.opacity)
                            .frame(width: 15, height: 15)
                    }
                }
            }
        }
        .padding(.vertical, 4)
        .padding(.horizontal, 6)
        .background {
            Capsule()
                .fill(.ultraThickMaterial)
                .environment(\.colorScheme, .dark)
                .overlay {
                    Capsule()
                        .fill(Color.black.opacity(0.35))
                }
        }
        .environment(\.isEnabled, true)
    }
}
