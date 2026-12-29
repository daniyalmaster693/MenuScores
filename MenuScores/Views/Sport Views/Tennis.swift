//
//  Tennis.swift
//  MenuScores
//
//  Created by Daniyal Master on 2025-11-22.
//

import DynamicNotchKit
import SwiftUI

struct TennisMenu: View {
    let title: String
    @ObservedObject var viewModel: TennisListView
    let league: String
    let fetchURL: () -> URL

    @Binding var pinnedByNotch: Bool
    @Binding var pinnedByMenubar: Bool

    @Binding var menubarTitle: String
    @Binding var currentTitle: String

    @Binding var currentGameID: String
    @Binding var currentGameState: String
    @Binding var previousGameState: String?

    @AppStorage("enableNotch") private var enableNotch = true
    @AppStorage("notchScreenIndex") private var notchScreenIndex = 0

    @AppStorage("refreshInterval") private var selectedOption = "15 seconds"
    @AppStorage("notiGameStart") private var notiGameStart = false
    @AppStorage("notiGameComplete") private var notiGameComplete = false

    private var refreshInterval: TimeInterval {
        switch selectedOption {
        case "10 seconds": return 10
        case "15 seconds": return 15
        case "20 seconds": return 20
        case "30 seconds": return 30
        case "40 seconds": return 40
        case "50 seconds": return 50
        case "1 minute": return 60
        case "2 minutes": return 120
        case "5 minutes": return 300
        default: return 15
        }
    }

    var body: some View {
        Menu(title) {
            if !viewModel.tennisGames.isEmpty {
                ForEach(Array(viewModel.tennisGames.enumerated()), id: \.1.id) { _, game in
                    Menu {
                        ForEach(game.groupings, id: \.grouping.id) { group in
                            Menu(group.grouping.displayName) {
                                let currentDate = getCurrentDate()

                                let sortedDates = group.competitions.filter { competition in
                                    let competitionDate = competition.date.prefix(10)
                                    return competitionDate == currentDate
                                }

                                if sortedDates.isEmpty {
                                    Text("No Games Scheduled")
                                } else {
                                    Text(currentDate)
                                        .font(.headline)
                                    Divider().padding(.bottom)

                                    ForEach(sortedDates, id: \.id) { competition in
                                        let team1 = competition.competitors?.first?.athlete?.shortName ?? competition.competitors?.first?.roster?.shortDisplayName ?? "Player 1"
                                        let team2 = competition.competitors?.dropFirst().first?.athlete?.shortName ?? competition.competitors?.dropFirst().first?.roster?.shortDisplayName ?? "Player 2"

                                        let winner = competition.competitors?.first(where: { $0.winner == true })

                                        let winnerName = winner?.athlete?.shortName
                                            ?? winner?.roster?.shortDisplayName
                                            ?? "Winner"

                                        let time = formattedTime(from: competition.date)

                                        let status = competition.status?.type.state ?? "pre"
                                        let set = competition.status?.period ?? 0

                                        let statusSuffix: String = {
                                            switch status {
                                            case "pre":
                                                return "@ \(time)"
                                            case "in":
                                                return "    S\(set)"
                                            case "post":
                                                return "    (W: \(winnerName))"
                                            default:
                                                return ""
                                            }
                                        }()

                                        let tennisTitle = "\(team1) - \(team2) \(statusSuffix)"

                                        Menu {
                                            Button {
                                                menubarTitle = displayTennisMenuBarText(for: competition)
                                                currentTitle = displayTennisText(for: competition)

                                                currentGameID = competition.id
                                                currentGameState = competition.status?.type.state ?? "pre"

                                                pinnedByMenubar = true
                                                pinnedByNotch = false
                                            } label: {
                                                Label {
                                                    Text("Pin Game to Menubar")
                                                } icon: {
                                                    Image(systemName: "menubar.rectangle")
                                                        .font(.system(size: 18))
                                                        .frame(width: 20, height: 20)
                                                }
                                                .labelStyle(.titleAndIcon)
                                            }

                                            if enableNotch {
                                                Button {
                                                    currentGameID = competition.id
                                                    currentGameState = competition.status?.type.state ?? "pre"

                                                    pinnedByNotch = true
                                                    pinnedByMenubar = false

                                                    Task {
                                                        await NotchViewModel.shared.pinGame(
                                                            tennisCompetition: competition,
                                                            sport: "Tennis",
                                                            league: league,
                                                            gameID: competition.id,
                                                            gameState: competition.status?.type.state ?? "pre"
                                                        )
                                                    }
                                                } label: {
                                                    Label {
                                                        Text("Pin Game to \(DeviceManager.shared.displayName)")
                                                    } icon: {
                                                        Image(systemName: "macbook")
                                                            .font(.system(size: 18))
                                                            .frame(width: 20, height: 20)
                                                    }
                                                    .labelStyle(.titleAndIcon)
                                                }
                                            }

                                            Button {
                                                if let urlString = game.links?.first?.href, let url = URL(string: urlString) {
                                                    NSWorkspace.shared.open(url)
                                                }
                                            } label: {
                                                Label {
                                                    Text("View Game Details")
                                                } icon: {
                                                    Image(systemName: "info.circle")
                                                        .font(.system(size: 18))
                                                        .frame(width: 20, height: 20)
                                                }
                                                .labelStyle(.titleAndIcon)
                                            }
                                        } label: {
                                            Label {
                                                Text("\(tennisTitle)")
                                            } icon: {
                                                AsyncImage(
                                                    url: URL(string: competition.competitors?.first?.athlete?.flag?.href ?? competition.competitors?.first?.roster?.athletes?.first?.flag?.href ?? "https://a.espncdn.com/combiner/i?img=/redesign/assets/img/icons/ESPN-icon-tennis.png&h=80&w=80&scale=crop&cquality=40")
                                                ) { image in
                                                    image.resizable().scaledToFit()
                                                } placeholder: {
                                                    ProgressView()
                                                }
                                                .frame(width: 40, height: 40)
                                            }
                                            .labelStyle(.titleAndIcon)
                                        }
                                    }
                                }
                            }
                        }
                    } label: {
                        Label {
                            Text(game.shortName ?? "")
                        } icon: {
                            AsyncImage(
                                url: URL(string: "https://a.espncdn.com/combiner/i?img=/redesign/assets/img/icons/ESPN-icon-tennis.png&h=80&w=80&scale=crop&cquality=40")
                            ) { image in
                                image.resizable().scaledToFit()
                            } placeholder: {
                                ProgressView()
                            }
                            .frame(width: 40, height: 40)
                        }
                        .labelStyle(.titleAndIcon)
                    }
                }
            }
        }
        .onAppear {
            RefreshManager.shared.registerRefreshAction(
                for: league,
                currentGameID: $currentGameID,
                currentGameState: $currentGameState,
                menubarTitle: $menubarTitle,
                currentTitle: $currentTitle
            ) {
                Task {
                    await RefreshManager.shared.performRefresh(
                        tennisViewModel: viewModel,
                        league: league,
                        fetchURL: fetchURL,
                        menubarTitle: $menubarTitle,
                        currentTitle: $currentTitle,
                        currentGameID: $currentGameID,
                        currentGameState: $currentGameState,
                        previousGameState: $previousGameState,
                        type: .tennis,
                        pinnedByMenubar: $pinnedByMenubar,
                        pinnedByNotch: $pinnedByNotch,
                        notchViewModel: NotchViewModel.shared
                    )
                }
            }
        }
        .onDisappear {
            RefreshManager.shared.unregisterRefreshAction(for: league)
        }
    }
}
