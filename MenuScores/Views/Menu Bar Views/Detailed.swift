//
//  Detailed.swift
//  MenuScores
//
//  Created by Daniyal Master on 2026-12-19.
//

import SwiftUI

struct DetailedMenuBar: View {
    @State private var headlineText: String = "Bolduc scores in OT for Canadiens to send Maple Leafs to 7th straight loss"

    var body: some View {
        VStack {
            HStack {
                HStack(spacing: 4) {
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
                                .frame(width: 32, height: 32)
                        } else {
                            Color.clear
                                .transition(.opacity)
                                .frame(width: 32, height: 32)
                        }
                    }

                    VStack {
                        Text("2")
                            .font(.system(size: 22, weight: .medium))

                        Text("TOR")
                            .font(.system(size: 12, weight: .medium))
                    }
                }

                Text("Final")
                    .font(.system(size: 19, weight: .semibold))
                    .padding(.horizontal, 35)

                HStack(spacing: 4) {
                    VStack {
                        Text("3")
                            .font(.system(size: 22, weight: .medium))

                        Text("MTL")
                            .font(.system(size: 12, weight: .medium))
                    }

                    AsyncImage(
                        url: URL(string:
                            "https://a.espncdn.com/i/teamlogos/nhl/500/scoreboard/mtl.png"
                        )
                    ) { phase in
                        if let image = phase.image {
                            image
                                .resizable()
                                .interpolation(.high)
                                .scaledToFit()
                                .transition(.opacity)
                                .frame(width: 32, height: 32)
                        } else {
                            Color.clear
                                .transition(.opacity)
                                .frame(width: 32, height: 32)
                        }
                    }
                }
            }

            HStack(spacing: 10) {
                Capsule()
                    .fill(.white)
                    .frame(width: 3, height: 16)

                MarqueeText($headlineText,
                            font: .system(size: 14, weight: .medium),
                            nsFont: .body,
                            textColor: .white,
                            frameWidth: 247)
                    .fontWeight(.medium)
            }
            .padding(.top, 10)
            .padding(.horizontal, 20)
            .frame(maxWidth: .infinity, alignment: .center)
        }
        .frame(width: 300, height: 120)
    }
}
