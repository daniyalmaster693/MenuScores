//
//  Cricket.swift
//  MenuScores
//
//  Created by Daniyal Master on 2026-09-02.
//

import DynamicNotchKit
import SwiftUI

struct CricketMenu: View {
    let title: String
    @ObservedObject var viewModel: CricketListView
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
            if viewModel.cricketGames.isEmpty {
                Text("No Games Scheduled")
            } else {
                Text(formattedCricketDate(from: viewModel.cricketGames.first?.date ?? "Invalid Date"))
                    .font(.headline)

                Divider().padding(.bottom)

                ForEach(viewModel.cricketGames, id: \.id) { cricketGame in
                    Menu {
                        Button {
                            currentTitle = displayCricketText(for: cricketGame)

                            currentGameID = cricketGame.id
                            currentGameState = cricketGame.fullStatus.type.state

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
                                currentGameID = cricketGame.id
                                currentGameState = cricketGame.fullStatus.type.state

                                pinnedByNotch = true
                                pinnedByMenubar = false

                                Task {
                                    await NotchViewModel.shared.pinGame(
                                        cricketCompetition: cricketGame,
                                        sport: "Cricket",
                                        league: league,
                                        gameID: cricketGame.id,
                                        gameState: cricketGame.fullStatus.type.state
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

                        Divider()

                        Button {
                            if let urlString = cricketGame.links?.first?.href, let url = URL(string: urlString) {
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
                            Text(displayCricketText(for: cricketGame))
                        } icon: {
                            AsyncImage(
                                url: URL(
                                    string: (cricketGame.competitors[1].logo == nil || cricketGame.competitors[1].color.isEmpty)
                                        ? "https://a.espncdn.com/combiner/i?img=/redesign/assets/img/icons/ESPN-icon-cricket.png&h=80&w=80&scale=crop&cquality=40"
                                        : cricketGame.competitors[1].logo!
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
                        cricketViewModel: viewModel,
                        league: league,
                        fetchURL: fetchURL,
                        menubarTitle: $menubarTitle,
                        currentTitle: $currentTitle,
                        currentGameID: $currentGameID,
                        currentGameState: $currentGameState,
                        previousGameState: $previousGameState,
                        type: .cricket,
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
