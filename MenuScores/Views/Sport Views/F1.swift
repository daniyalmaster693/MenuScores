//
//  F1.swift
//  MenuScores
//
//  Created by Daniyal Master on 2025-08-03.
//

import DynamicNotchKit
import SwiftUI

struct F1Menu: View {
    let title: String
    @ObservedObject var viewModel: RacingListView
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
            let groupedByRace = Dictionary(grouping: viewModel.races) { race in
                race.shortName
            }

            let sortedRaces = viewModel.races.reduce(into: [String]()) { result, race in
                if !result.contains(race.shortName) {
                    result.append(race.shortName)
                }
            }

            if sortedRaces.isEmpty {
                Text("No Races Scheduled")
            } else {
                ForEach(sortedRaces, id: \.self) { raceName in
                    if let raceEvents = groupedByRace[raceName] {
                        Menu {
                            let groupedByDate = Dictionary(grouping: raceEvents) { race in
                                formattedRaceDate(from: race.date)
                            }

                            let sortedDates = groupedByDate.keys.sorted()

                            ForEach(sortedDates, id: \.self) { date in
                                if let racesForDate = groupedByDate[date] {
                                    Menu(date) {
                                        ForEach(racesForDate, id: \.competitionId) { race in
                                            Menu {
                                                Button {
                                                    menubarTitle = displayF1MenuBarText(for: race)
                                                    currentTitle = displayF1Text(for: race)

                                                    currentGameID = race.competitionId
                                                    currentGameState = race.fullStatus.type.state

                                                    pinnedByMenubar = true
                                                    pinnedByNotch = false
                                                } label: {
                                                    Label {
                                                        Text("Pin Race to Menubar")
                                                    } icon: {
                                                        Image(systemName: "menubar.rectangle")
                                                            .font(.system(size: 18))
                                                            .frame(width: 20, height: 20)
                                                    }
                                                    .labelStyle(.titleAndIcon)
                                                }

                                                if enableNotch {
                                                    Button {
                                                        currentGameID = race.competitionId
                                                        currentGameState = race.fullStatus.type.state

                                                        pinnedByNotch = true
                                                        pinnedByMenubar = false

                                                        Task {
                                                            await NotchViewModel.shared.pinGame(
                                                                racingCompetition: race,
                                                                sport: "F1",
                                                                league: league,
                                                                gameID: race.competitionId,
                                                                gameState: race.fullStatus.type.state
                                                            )
                                                        }
                                                    } label: {
                                                        Label {
                                                            Text("Pin Race to \(DeviceManager.shared.displayName)")
                                                        } icon: {
                                                            Image(systemName: "macbook")
                                                                .font(.system(size: 18))
                                                                .frame(width: 20, height: 20)
                                                        }
                                                        .labelStyle(.titleAndIcon)
                                                    }
                                                }

                                                Divider()

                                                Button {
                                                    if let urlString = race.links.first?.href, let url = URL(string: urlString) {
                                                        NSWorkspace.shared.open(url)
                                                    }
                                                } label: {
                                                    Label {
                                                        Text("View Race Details")
                                                    } icon: {
                                                        Image(systemName: "info.circle")
                                                            .font(.system(size: 18))
                                                            .frame(width: 20, height: 20)
                                                    }
                                                    .labelStyle(.titleAndIcon)
                                                }
                                            } label: {
                                                Label {
                                                    Text(displayF1Text(for: race))
                                                } icon: {
                                                    AsyncImage(
                                                        url: URL(
                                                            string:
                                                            "https://a.espncdn.com/combiner/i?img=/i/teamlogos/leagues/500/f1.png&w=100&h=100&transparent=true"
                                                        )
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
                                Text(raceName)
                            } icon: {
                                AsyncImage(
                                    url: URL(
                                        string: "https://a.espncdn.com/combiner/i?img=/i/teamlogos/countries/500/\(f1CountryCode(for: raceName)).png&scale=crop&cquality=40&location=origin&w=80&h=80"
                                    )
                                ) { image in
                                    image.resizable().scaledToFit()
                                } placeholder: {
                                    ProgressView()
                                }
                                .frame(width: 20, height: 20)
                            }
                            .labelStyle(.titleAndIcon)
                        }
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
                        racingViewModel: viewModel,
                        league: league,
                        fetchURL: fetchURL,
                        menubarTitle: $menubarTitle,
                        currentTitle: $currentTitle,
                        currentGameID: $currentGameID,
                        currentGameState: $currentGameState,
                        previousGameState: $previousGameState,
                        type: .racing,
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
