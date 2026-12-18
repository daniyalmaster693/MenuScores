//
//  Compact.swift
//  MenuScores
//
//  Created by Daniyal Master on 2026-08-07.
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
                ) { image in
                    image
                        .resizable()
                        .interpolation(.high)
                        .scaledToFit()

                } placeholder: {
                    Color.clear
                }
                .frame(width: 18, height: 18)

                Text("1")
                    .font(.system(size: 14))
            }

            Text("-")
                .font(.system(size: 14))

            HStack {
                Text("2")
                    .font(.system(size: 14))

                AsyncImage(
                    url: URL(string:
                        "https://a.espncdn.com/i/teamlogos/nhl/500-dark/scoreboard/nj.png"
                    )
                ) { image in
                    image
                        .resizable()
                        .interpolation(.high)
                        .scaledToFit()
                } placeholder: {
                    Color.clear
                }
                .frame(width: 18, height: 18)
            }
        }
        .padding(.horizontal, 5)
        .frame(width: 115, height: 22)
    }
}
