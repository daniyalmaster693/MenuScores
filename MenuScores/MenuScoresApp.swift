//
//  MenuScoresApp.swift
//  MenuScores
//
//  Created by Daniyal Master on 2025-05-03.
//

import DynamicNotchKit
import SwiftUI

class LeagueSelectionModel: ObservableObject {
    @Published var currentLeague: String = ""
}

extension LeagueSelectionModel {
    static let shared = LeagueSelectionModel()
}

@main
struct MenuScoresApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) private var appDelegate
    private let updateManager = UpdateManager()

    // Toggled League Settings

    @AppStorage("enableNHL") private var enableNHL = true
    @AppStorage("enableHNCAAM") private var enableHNCAAM = false
    @AppStorage("enableHNCAAF") private var enableHNCAAF = false

    @AppStorage("enableNBA") private var enableNBA = true
    @AppStorage("enableWNBA") private var enableWNBA = false
    @AppStorage("enableNCAAM") private var enableNCAAM = false
    @AppStorage("enableNCAAF") private var enableNCAAF = false
    @AppStorage("enableSNBA") private var enableSNBA = false
    @AppStorage("enableGNBA") private var enableGNBA = false

    @AppStorage("enableNFL") private var enableNFL = true
    @AppStorage("enableAFL") private var enableAFL = false
    @AppStorage("enableFNCAA") private var enableFNCAA = false

    @AppStorage("enableMLB") private var enableMLB = true
    @AppStorage("enableBNCAA") private var enableBNCAA = false
    @AppStorage("enableSNCAA") private var enableSNCAA = false

    @AppStorage("enableF1") private var enableF1 = false
    @AppStorage("enableNC") private var enableNC = false
    @AppStorage("enableNCS") private var enableNCS = false
    @AppStorage("enableNCT") private var enableNCT = false
    @AppStorage("enableIRL") private var enableIRL = false

    @AppStorage("enablePGA") private var enablePGA = false
    @AppStorage("enableLPGA") private var enableLPGA = false

    @AppStorage("enableMLS") private var enableMLS = true
    @AppStorage("enableNWSL") private var enableNWSL = false
    @AppStorage("enableUEFA") private var enableUEFA = false
    @AppStorage("enableUEFAN") private var enableUEFAN = false
    @AppStorage("enableEUEFA") private var enableEUEFA = false
    @AppStorage("enableWUEFA") private var enableWUEFA = false
    @AppStorage("enableMEX") private var enableMEX = false
    @AppStorage("enableFRA") private var enableFRA = false
    @AppStorage("enableNED") private var enableNED = false
    @AppStorage("enablePOR") private var enablePOR = false
    @AppStorage("enableEPL") private var enableEPL = false
    @AppStorage("enableWEPL") private var enableWEPL = false
    @AppStorage("enableESP") private var enableESP = false
    @AppStorage("enableGER") private var enableGER = false
    @AppStorage("enableITA") private var enableITA = false
    @AppStorage("enableTUR") private var enableTUR = false
    @AppStorage("enableBRA1") private var enableBRA1 = false
    @AppStorage("enableBRA2") private var enableBRA2 = false
    @AppStorage("enableKSA") private var enableKSA = false

    @AppStorage("enableATP") private var enableATP = false
    @AppStorage("enableWTA") private var enableWTA = false

    @AppStorage("enableUFC") private var enableUFC = false

    @AppStorage("enableIPL") private var enableIPL = false
    @AppStorage("enableWPL") private var enableWPL = false
    @AppStorage("enablePSL") private var enablePSL = false
    @AppStorage("enableLPL") private var enableLPL = false
    @AppStorage("enableBPL") private var enableBPL = false
    @AppStorage("enableCPL") private var enableCPL = false
    @AppStorage("enableBBL") private var enableBBL = false
    @AppStorage("enableWBBL") private var enableWBBL = false
    @AppStorage("enableMLC") private var enableMLC = false
    @AppStorage("enableTHM100") private var enableTHM100 = false
    @AppStorage("enableTHW100") private var enableTHW100 = false
    @AppStorage("enableSA20") private var enableSA20 = false
    @AppStorage("enableILT20") private var enableILT20 = false
    @AppStorage("enableVB20") private var enableVB20 = false
    @AppStorage("enableABT10") private var enableABT10 = false
    @AppStorage("enableGLCT20") private var enableGLCT20 = false
    @AppStorage("enableCS60") private var enableCS60 = false
    @AppStorage("enableMSS") private var enableMSS = false
    @AppStorage("enableWSS") private var enableWSS = false

    @AppStorage("enableNLL") private var enableNLL = false
    @AppStorage("enablePLL") private var enablePLL = false
    @AppStorage("enableLNCAAM") private var enableLNCAAM = false
    @AppStorage("enableLNCAAF") private var enableLNCAAF = false

    @AppStorage("enableVNCAAM") private var enableVNCAAM = false
    @AppStorage("enableVNCAAF") private var enableVNCAAF = false

    @AppStorage("enableOMIHC") private var enableOMIHC = false
    @AppStorage("enableOWIHC") private var enableOWIHC = false
    @AppStorage("enableOMB") private var enableOMB = false
    @AppStorage("enableOWB") private var enableOWB = false
    @AppStorage("enableOMC") private var enableOMC = false
    @AppStorage("enableOWC") private var enableOWC = false

    @AppStorage("enableFFWC") private var enableFFWC = false
    @AppStorage("enableFFWWC") private var enableFFWWC = false
    @AppStorage("enableFFWCQUEFA") private var enableFFWCQUEFA = false
    @AppStorage("enableCONCACAF") private var enableCONCACAF = false
    @AppStorage("enableCONMEBOL") private var enableCONMEBOL = false
    @AppStorage("enableCAF") private var enableCAF = false
    @AppStorage("enableAFC") private var enableAFC = false
    @AppStorage("enableOFC") private var enableOFC = false

    @AppStorage("enableICCMWC") private var enableICCMWC = false
    @AppStorage("enableICCMT20") private var enableICCMT20 = false
    @AppStorage("enableICCT") private var enableICCT = false
    @AppStorage("enableICCTC") private var enableICCTC = false
    @AppStorage("enableIWWC") private var enableIWWC = false
    @AppStorage("enableICCWT20") private var enableICCWT20 = false
    @AppStorage("enableICCWC") private var enableICCWC = false
    @AppStorage("enableMAT20") private var enableMAT20 = false
    @AppStorage("enableWAC") private var enableWAC = false

    // Pin States

    @State private var pinnedByNotch = false
    @State private var pinnedByMenubar = false

    // Title State

    @State var menubartitle: String = ""
    @State var currentTitle: String = ""

    // Game ID

    @State var currentGameID: String = ""
    @State var currentGameState: String = "pre"
    @State private var previousGameState: String? = nil

    // Notch Data

    @StateObject private var notchViewModel = NotchViewModel()

    // Notch Behaviors

    @AppStorage("enableNotch") private var enableNotch = true
    @AppStorage("notchScreenIndex") private var notchScreenIndex = 0

    // League Fetching

    @StateObject private var nhlVM = GamesListView()
    @StateObject private var hncaamVM = GamesListView()
    @StateObject private var hncaafVM = GamesListView()

    @StateObject private var nbaVM = GamesListView()
    @StateObject private var wnbaVM = GamesListView()
    @StateObject private var ncaamVM = GamesListView()
    @StateObject private var ncaafVM = GamesListView()
    @StateObject private var snbaVM = GamesListView()
    @StateObject private var gnbaVM = GamesListView()

    @StateObject private var nflVM = GamesListView()
    @StateObject private var aflVM = GamesListView()
    @StateObject private var fncaaVM = GamesListView()

    @StateObject private var mlbVM = GamesListView()
    @StateObject private var bncaaVM = GamesListView()
    @StateObject private var sncaaVM = GamesListView()

    @StateObject private var f1VM = RacingListView()
    @StateObject private var ncVM = RacingListView()
    @StateObject private var ncsVM = RacingListView()
    @StateObject private var nctVM = RacingListView()
    @StateObject private var irlVM = RacingListView()

    @StateObject private var pgaVM = GamesListView()
    @StateObject private var lpgaVM = GamesListView()

    @StateObject private var uefaVM = GamesListView()
    @StateObject private var uefanVM = GamesListView()
    @StateObject private var euefaVM = GamesListView()
    @StateObject private var wuefaVM = GamesListView()
    @StateObject private var mlsVM = GamesListView()
    @StateObject private var nwslVM = GamesListView()
    @StateObject private var mexVM = GamesListView()
    @StateObject private var fraVM = GamesListView()
    @StateObject private var nedVM = GamesListView()
    @StateObject private var porVM = GamesListView()
    @StateObject private var eplVM = GamesListView()
    @StateObject private var weplVM = GamesListView()
    @StateObject private var espVM = GamesListView()
    @StateObject private var gerVM = GamesListView()
    @StateObject private var itaVM = GamesListView()
    @StateObject private var turVM = GamesListView()
    @StateObject private var bra1VM = GamesListView()
    @StateObject private var bra2VM = GamesListView()
    @StateObject private var ksaVM = GamesListView()

    @StateObject private var atpVM = TennisListView()
    @StateObject private var wtaVM = TennisListView()

    @StateObject private var ufcVM = FightingListView()

    @StateObject private var iplVM = CricketListView()
    @StateObject private var wplVM = CricketListView()
    @StateObject private var pslVM = CricketListView()
    @StateObject private var lplVM = CricketListView()
    @StateObject private var bplVM = CricketListView()
    @StateObject private var cplVM = CricketListView()
    @StateObject private var bblVM = CricketListView()
    @StateObject private var wbblVM = CricketListView()
    @StateObject private var mlcVM = CricketListView()
    @StateObject private var thm100VM = CricketListView()
    @StateObject private var thw100VM = CricketListView()
    @StateObject private var sa20VM = CricketListView()
    @StateObject private var ilt20VM = CricketListView()
    @StateObject private var vb20VM = CricketListView()
    @StateObject private var abt10VM = CricketListView()
    @StateObject private var glct20VM = CricketListView()
    @StateObject private var cs60VM = CricketListView()
    @StateObject private var mssVM = CricketListView()
    @StateObject private var wssVM = CricketListView()

    @StateObject private var nllVM = GamesListView()
    @StateObject private var pllVM = GamesListView()
    @StateObject private var lncaamVM = GamesListView()
    @StateObject private var lncaafVM = GamesListView()

    @StateObject private var vncaamVM = GamesListView()
    @StateObject private var vncaafVM = GamesListView()

    @StateObject private var omihcVM = GamesListView()
    @StateObject private var owihcVM = GamesListView()
    @StateObject private var ombVM = GamesListView()
    @StateObject private var owbVM = GamesListView()
    @StateObject private var omcVM = CricketListView()
    @StateObject private var owcVM = CricketListView()

    @StateObject private var ffwcVM = GamesListView()
    @StateObject private var ffwwcVM = GamesListView()
    @StateObject private var ffwcquefaVM = GamesListView()
    @StateObject private var conmebolVM = GamesListView()
    @StateObject private var concacafVM = GamesListView()
    @StateObject private var cafVM = GamesListView()
    @StateObject private var afcVM = GamesListView()
    @StateObject private var ofcVM = GamesListView()

    @StateObject private var iccmwcVM = CricketListView()
    @StateObject private var iccmt20VM = CricketListView()
    @StateObject private var icctVM = CricketListView()
    @StateObject private var icctcVM = CricketListView()
    @StateObject private var iwwcVM = CricketListView()
    @StateObject private var iccwt20VM = CricketListView()
    @StateObject private var iccwcVM = CricketListView()
    @StateObject private var mat20VM = CricketListView()
    @StateObject private var wacVM = CricketListView()

    var body: some Scene {
        MenuBarExtra {
            if enableNHL {
                HockeyMenu(
                    title: "NHL",
                    viewModel: nhlVM,
                    league: "NHL",
                    fetchURL: Scoreboard.Urls.nhl,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableHNCAAM {
                HockeyMenu(
                    title: "NCAA M Hockey",
                    viewModel: hncaamVM,
                    league: "HNCAAM",
                    fetchURL: Scoreboard.Urls.hncaam,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableHNCAAF {
                HockeyMenu(
                    title: "NCAA F Hockey",
                    viewModel: hncaafVM,
                    league: "HNCAAF",
                    fetchURL: Scoreboard.Urls.hncaaf,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableNBA {
                BasketballMenu(
                    title: "NBA",
                    viewModel: nbaVM,
                    league: "NBA",
                    fetchURL: Scoreboard.Urls.nba,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableWNBA {
                BasketballMenu(
                    title: "WNBA",
                    viewModel: wnbaVM,
                    league: "WNBA",
                    fetchURL: Scoreboard.Urls.wnba,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableNCAAM {
                BasketballMenu(
                    title: "NCAA M Basketball",
                    viewModel: ncaamVM,
                    league: "NCAA M",
                    fetchURL: Scoreboard.Urls.ncaam,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableNCAAF {
                BasketballMenu(
                    title: "NCAA F Basketball",
                    viewModel: ncaafVM,
                    league: "NCAA F",
                    fetchURL: Scoreboard.Urls.ncaaf,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableSNBA {
                BasketballMenu(
                    title: "NBA Summer",
                    viewModel: snbaVM,
                    league: "SNBA",
                    fetchURL: Scoreboard.Urls.snba,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableGNBA {
                BasketballMenu(
                    title: "NBA G League",
                    viewModel: gnbaVM,
                    league: "GNBA",
                    fetchURL: Scoreboard.Urls.gnba,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableNFL {
                FootballMenu(
                    title: "NFL",
                    viewModel: nflVM,
                    league: "NFL",
                    fetchURL: Scoreboard.Urls.nfl,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableAFL {
                FootballMenu(
                    title: "AFL",
                    viewModel: aflVM,
                    league: "AFL",
                    fetchURL: Scoreboard.Urls.afl,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableFNCAA {
                FootballMenu(
                    title: "NCAA Football",
                    viewModel: fncaaVM,
                    league: "FNCAA",
                    fetchURL: Scoreboard.Urls.fncaa,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableMLB {
                BaseballMenu(
                    title: "MLB",
                    viewModel: mlbVM,
                    league: "MLB",
                    fetchURL: Scoreboard.Urls.mlb,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableBNCAA {
                BaseballMenu(
                    title: "NCAA Baseball",
                    viewModel: bncaaVM,
                    league: "BNCAA",
                    fetchURL: Scoreboard.Urls.bncaa,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableSNCAA {
                BaseballMenu(
                    title: "NCAA Softball",
                    viewModel: sncaaVM,
                    league: "SNCAA",
                    fetchURL: Scoreboard.Urls.sncaa,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableMLS {
                SoccerMenu(
                    title: "MLS",
                    viewModel: mlsVM,
                    league: "MLS",
                    fetchURL: Scoreboard.Urls.mls,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableNWSL {
                SoccerMenu(
                    title: "NWSL",
                    viewModel: nwslVM,
                    league: "NWSL",
                    fetchURL: Scoreboard.Urls.nwsl,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableUEFA {
                SoccerMenu(
                    title: "Champions League",
                    viewModel: uefaVM,
                    league: "UEFA",
                    fetchURL: Scoreboard.Urls.uefa,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableUEFAN {
                SoccerMenu(
                    title: "UEFA Nations League",
                    viewModel: uefanVM,
                    league: "UEFAN",
                    fetchURL: Scoreboard.Urls.uefan,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableEUEFA {
                SoccerMenu(
                    title: "Europa Champions League",
                    viewModel: euefaVM,
                    league: "EUEFA",
                    fetchURL: Scoreboard.Urls.euefa,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableWUEFA {
                SoccerMenu(
                    title: "Womans Champions League",
                    viewModel: wuefaVM,
                    league: "WUEFA",
                    fetchURL: Scoreboard.Urls.wuefa,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableEPL {
                SoccerMenu(
                    title: "Premier League",
                    viewModel: eplVM,
                    league: "EPL",
                    fetchURL: Scoreboard.Urls.epl,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableWEPL {
                SoccerMenu(
                    title: "Women's Super League",
                    viewModel: weplVM,
                    league: "wepl",
                    fetchURL: Scoreboard.Urls.wepl,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableESP {
                SoccerMenu(
                    title: "La Liga",
                    viewModel: espVM,
                    league: "ESP",
                    fetchURL: Scoreboard.Urls.esp,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableGER {
                SoccerMenu(
                    title: "Budesliga",
                    viewModel: gerVM,
                    league: "GER",
                    fetchURL: Scoreboard.Urls.ger,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableITA {
                SoccerMenu(
                    title: "Serie A",
                    viewModel: itaVM,
                    league: "ITA",
                    fetchURL: Scoreboard.Urls.ita,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableMEX {
                SoccerMenu(
                    title: "Liga MX",
                    viewModel: mexVM,
                    league: "MEX",
                    fetchURL: Scoreboard.Urls.mex,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableFRA {
                SoccerMenu(
                    title: "Ligue 1",
                    viewModel: fraVM,
                    league: "FRA",
                    fetchURL: Scoreboard.Urls.fra,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableNED {
                SoccerMenu(
                    title: "Eredivisie",
                    viewModel: nedVM,
                    league: "NED",
                    fetchURL: Scoreboard.Urls.ned,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enablePOR {
                SoccerMenu(
                    title: "Primeira Liga",
                    viewModel: porVM,
                    league: "POR",
                    fetchURL: Scoreboard.Urls.por,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableTUR {
                SoccerMenu(
                    title: "Turkish Super Lig",
                    viewModel: turVM,
                    league: "TUR",
                    fetchURL: Scoreboard.Urls.tur,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableBRA1 {
                SoccerMenu(
                    title: "Brazilian Serie A",
                    viewModel: bra1VM,
                    league: "BRA1",
                    fetchURL: Scoreboard.Urls.bra1,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableBRA2 {
                SoccerMenu(
                    title: "Brazilian Serie B",
                    viewModel: bra2VM,
                    league: "BRA2",
                    fetchURL: Scoreboard.Urls.bra2,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableKSA {
                SoccerMenu(
                    title: "Saudi Pro League",
                    viewModel: ksaVM,
                    league: "KSA",
                    fetchURL: Scoreboard.Urls.ksa,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableF1 {
                F1Menu(
                    title: "F1",
                    viewModel: f1VM,
                    league: "F1",
                    fetchURL: Scoreboard.Urls.f1,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableNC {
                RacingMenu(
                    title: "Nascar Premier",
                    viewModel: ncVM,
                    league: "NC",
                    fetchURL: Scoreboard.Urls.nc,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableNCS {
                RacingMenu(
                    title: "Nascar Secondary",
                    viewModel: ncsVM,
                    league: "NCS",
                    fetchURL: Scoreboard.Urls.ncs,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableNCT {
                RacingMenu(
                    title: "Nascar Truck",
                    viewModel: nctVM,
                    league: "NCT",
                    fetchURL: Scoreboard.Urls.nct,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableIRL {
                RacingMenu(
                    title: "IndyCar",
                    viewModel: irlVM,
                    league: "IRL",
                    fetchURL: Scoreboard.Urls.irl,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enablePGA {
                GolfMenu(
                    title: "PGA",
                    viewModel: pgaVM,
                    league: "PGA",
                    fetchURL: Scoreboard.Urls.pga,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableLPGA {
                GolfMenu(
                    title: "LPGA",
                    viewModel: lpgaVM,
                    league: "LPGA",
                    fetchURL: Scoreboard.Urls.lpga,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableATP {
                TennisMenu(
                    title: "ATP Tour",
                    viewModel: atpVM,
                    league: "ATP",
                    fetchURL: Scoreboard.Urls.atp,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableWTA {
                TennisMenu(
                    title: "WTA Tour",
                    viewModel: wtaVM,
                    league: "WTA",
                    fetchURL: Scoreboard.Urls.wta,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableUFC {
                FightingMenu(
                    title: "UFC",
                    viewModel: ufcVM,
                    league: "UFC",
                    fetchURL: Scoreboard.Urls.ufc,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableIPL {
                CricketMenu(
                    title: "IPL",
                    viewModel: iplVM,
                    league: "IPL",
                    fetchURL: Scoreboard.Urls.ipl,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableWPL {
                CricketMenu(
                    title: "WPL",
                    viewModel: wplVM,
                    league: "WPL",
                    fetchURL: Scoreboard.Urls.wpl,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enablePSL {
                CricketMenu(
                    title: "PSL",
                    viewModel: pslVM,
                    league: "PSL",
                    fetchURL: Scoreboard.Urls.psl,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableLPL {
                CricketMenu(
                    title: "LPL",
                    viewModel: lplVM,
                    league: "LPL",
                    fetchURL: Scoreboard.Urls.lpl,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableBPL {
                CricketMenu(
                    title: "BPL",
                    viewModel: bplVM,
                    league: "BPL",
                    fetchURL: Scoreboard.Urls.bpl,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableCPL {
                CricketMenu(
                    title: "CPL",
                    viewModel: cplVM,
                    league: "CPL",
                    fetchURL: Scoreboard.Urls.cpl,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableBBL {
                CricketMenu(
                    title: "BBL",
                    viewModel: bblVM,
                    league: "BBL",
                    fetchURL: Scoreboard.Urls.bbl,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableWBBL {
                CricketMenu(
                    title: "WBBL",
                    viewModel: wbblVM,
                    league: "WBBL",
                    fetchURL: Scoreboard.Urls.wbbl,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableMLC {
                CricketMenu(
                    title: "MLC",
                    viewModel: mlcVM,
                    league: "MLC",
                    fetchURL: Scoreboard.Urls.mlc,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableTHM100 {
                CricketMenu(
                    title: "The Hundred Men",
                    viewModel: thm100VM,
                    league: "THM100",
                    fetchURL: Scoreboard.Urls.thm100,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableTHW100 {
                CricketMenu(
                    title: "The Hundred Women",
                    viewModel: thw100VM,
                    league: "THW100",
                    fetchURL: Scoreboard.Urls.thw100,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableSA20 {
                CricketMenu(
                    title: "SA20",
                    viewModel: sa20VM,
                    league: "SA20",
                    fetchURL: Scoreboard.Urls.sa20,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableILT20 {
                CricketMenu(
                    title: "ILT20",
                    viewModel: ilt20VM,
                    league: "ILT20",
                    fetchURL: Scoreboard.Urls.ilt20,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableVB20 {
                CricketMenu(
                    title: "Vitality Blast T20",
                    viewModel: vb20VM,
                    league: "VB20",
                    fetchURL: Scoreboard.Urls.vb20,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableABT10 {
                CricketMenu(
                    title: "Abu Dhabi T10",
                    viewModel: abt10VM,
                    league: "ABT10",
                    fetchURL: Scoreboard.Urls.abt10,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableGLCT20 {
                CricketMenu(
                    title: "Global T20 Canada",
                    viewModel: glct20VM,
                    league: "GLCT20",
                    fetchURL: Scoreboard.Urls.glct20,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableCS60 {
                CricketMenu(
                    title: "Canada Super60",
                    viewModel: cs60VM,
                    league: "CS60",
                    fetchURL: Scoreboard.Urls.cs60,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableMSS {
                CricketMenu(
                    title: "Men's Super Smash",
                    viewModel: mssVM,
                    league: "MSS",
                    fetchURL: Scoreboard.Urls.mss,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableWSS {
                CricketMenu(
                    title: "Women's Super Smash",
                    viewModel: wssVM,
                    league: "WSS",
                    fetchURL: Scoreboard.Urls.wss,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableNLL {
                LacrosseMenu(
                    title: "NLL",
                    viewModel: nllVM,
                    league: "NLL",
                    fetchURL: Scoreboard.Urls.nll,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enablePLL {
                LacrosseMenu(
                    title: "PLL",
                    viewModel: pllVM,
                    league: "PLL",
                    fetchURL: Scoreboard.Urls.pll,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableLNCAAM {
                LacrosseMenu(
                    title: "NCAA M Lacrosse",
                    viewModel: lncaamVM,
                    league: "LNCAAM",
                    fetchURL: Scoreboard.Urls.lncaam,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableLNCAAF {
                LacrosseMenu(
                    title: "NCAA F Lacrosse",
                    viewModel: lncaafVM,
                    league: "LNCAAF",
                    fetchURL: Scoreboard.Urls.lncaaf,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableVNCAAM {
                VolleyballMenu(
                    title: "NCAA M Volleyball",
                    viewModel: vncaamVM,
                    league: "VNCAAM",
                    fetchURL: Scoreboard.Urls.vncaam,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableVNCAAF {
                VolleyballMenu(
                    title: "NCAA F Volleyball",
                    viewModel: vncaafVM,
                    league: "VNCAAF",
                    fetchURL: Scoreboard.Urls.vncaaf,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableOMIHC {
                HockeyMenu(
                    title: "Men's Olympic Ice Hockey",
                    viewModel: omihcVM,
                    league: "OMIHC",
                    fetchURL: Scoreboard.Urls.omihc,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableOWIHC {
                HockeyMenu(
                    title: "Women's Olympic Ice Hockey",
                    viewModel: owihcVM,
                    league: "OWIHC",
                    fetchURL: Scoreboard.Urls.owihc,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableOMB {
                BasketballMenu(
                    title: "Men's Olympic Basketball",
                    viewModel: ombVM,
                    league: "OMB",
                    fetchURL: Scoreboard.Urls.omb,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableOWB {
                BasketballMenu(
                    title: "Women's Olympic Basketball",
                    viewModel: owbVM,
                    league: "OWB",
                    fetchURL: Scoreboard.Urls.owb,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableOMC {
                CricketMenu(
                    title: "Men's Olympic Cricket",
                    viewModel: omcVM,
                    league: "OMC",
                    fetchURL: Scoreboard.Urls.omc,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableOWC {
                CricketMenu(
                    title: "Women's Olympic Cricket",
                    viewModel: owcVM,
                    league: "OWC",
                    fetchURL: Scoreboard.Urls.owc,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableFFWC {
                SoccerMenu(
                    title: "FIFA World Cup",
                    viewModel: ffwcVM,
                    league: "FFWC",
                    fetchURL: Scoreboard.Urls.ffwc,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableFFWWC {
                SoccerMenu(
                    title: "FIFA Women's World Cup",
                    viewModel: ffwwcVM,
                    league: "FFWWC",
                    fetchURL: Scoreboard.Urls.ffwwc,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableFFWCQUEFA {
                SoccerMenu(
                    title: "FIFA World Cup UEFA Qualifiers",
                    viewModel: ffwcquefaVM,
                    league: "FFWCQUEFA",
                    fetchURL: Scoreboard.Urls.ffwcquefa,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableCONMEBOL {
                SoccerMenu(
                    title: "FIFA World Cup CONMEBOL Qualifiers",
                    viewModel: conmebolVM,
                    league: "CONMEBOL",
                    fetchURL: Scoreboard.Urls.conmebol,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableCONCACAF {
                SoccerMenu(
                    title: "FIFA World Cup CONCACAF Qualifiers",
                    viewModel: concacafVM,
                    league: "CONCACAF",
                    fetchURL: Scoreboard.Urls.concacaf,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableCAF {
                SoccerMenu(
                    title: "FIFA World Cup African Qualifiers",
                    viewModel: cafVM,
                    league: "CAF",
                    fetchURL: Scoreboard.Urls.caf,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableAFC {
                SoccerMenu(
                    title: "FIFA World Cup Asian Qualifiers",
                    viewModel: afcVM,
                    league: "AFC",
                    fetchURL: Scoreboard.Urls.afc,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableOFC {
                SoccerMenu(
                    title: "FIFA World Cup Oceanian Qualifiers",
                    viewModel: ofcVM,
                    league: "OFC",
                    fetchURL: Scoreboard.Urls.ofc,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableICCWC {
                CricketMenu(
                    title: "ICC Cricket World Cup",
                    viewModel: iccwcVM,
                    league: "ICCWC",
                    fetchURL: Scoreboard.Urls.iccwc,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableICCMT20 {
                CricketMenu(
                    title: "ICC Men's T20 World Cup",
                    viewModel: iccmt20VM,
                    league: "ICCMT20",
                    fetchURL: Scoreboard.Urls.iccmt20,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableICCT {
                CricketMenu(
                    title: "ICC Champions Trophy",
                    viewModel: icctVM,
                    league: "ICCT",
                    fetchURL: Scoreboard.Urls.icct,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableICCTC {
                CricketMenu(
                    title: "ICC World Test Championship",
                    viewModel: icctcVM,
                    league: "ICCTC",
                    fetchURL: Scoreboard.Urls.icctc,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableIWWC {
                CricketMenu(
                    title: "ICC Women's World Cup",
                    viewModel: iwwcVM,
                    league: "IWWC",
                    fetchURL: Scoreboard.Urls.iwwc,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableICCWT20 {
                CricketMenu(
                    title: "ICC Women's T20 World Cup",
                    viewModel: iccwt20VM,
                    league: "ICCWT20",
                    fetchURL: Scoreboard.Urls.iccwt20,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableICCWC {
                CricketMenu(
                    title: "ICC Women's Championship",
                    viewModel: iccwcVM,
                    league: "ICCWC",
                    fetchURL: Scoreboard.Urls.iccwc,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableMAT20 {
                CricketMenu(
                    title: "Men's T20 Asia Cup",
                    viewModel: mat20VM,
                    league: "MAT20",
                    fetchURL: Scoreboard.Urls.mat20,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            if enableWAC {
                CricketMenu(
                    title: "Women's Asia Cup",
                    viewModel: wacVM,
                    league: "WAC",
                    fetchURL: Scoreboard.Urls.wac,
                    pinnedByNotch: $pinnedByNotch,
                    pinnedByMenubar: $pinnedByMenubar,
                    menubarTitle: $menubartitle,
                    currentTitle: $currentTitle,
                    currentGameID: $currentGameID,
                    currentGameState: $currentGameState,
                    previousGameState: $previousGameState
                )
            }

            Divider()
                .onAppear {
                    FavoritesManager.shared.registerViewModels(
                        nhl: nhlVM,
                        hncaam: hncaamVM,
                        hncaaf: hncaafVM,
                        nba: nbaVM,
                        wnba: wnbaVM,
                        ncaam: ncaamVM,
                        ncaaf: ncaafVM,
                        snba: snbaVM,
                        gnba: gnbaVM,
                        nfl: nflVM,
                        afl: aflVM,
                        fncaa: fncaaVM,
                        mlb: mlbVM,
                        bncaa: bncaaVM,
                        sncaa: sncaaVM,
                        f1: f1VM,
                        nc: ncVM,
                        ncs: ncsVM,
                        nct: nctVM,
                        irl: irlVM,
                        pga: pgaVM,
                        lpga: lpgaVM,
                        uefa: uefaVM,
                        uefan: uefanVM,
                        euefa: euefaVM,
                        wuefa: wuefaVM,
                        mls: mlsVM,
                        nwsl: nwslVM,
                        mex: mexVM,
                        fra: fraVM,
                        ned: nedVM,
                        por: porVM,
                        epl: eplVM,
                        wepl: weplVM,
                        esp: espVM,
                        ger: gerVM,
                        ita: itaVM,
                        tur: turVM,
                        bra1: bra1VM,
                        bra2: bra2VM,
                        ksa: ksaVM,
                        ipl: iplVM,
                        wpl: wplVM,
                        psl: pslVM,
                        lpl: lplVM,
                        bpl: bplVM,
                        bbl: bblVM,
                        wbbl: wbblVM,
                        mlc: mlcVM,
                        thm100: thm100VM,
                        thw100: thw100VM,
                        sa20: sa20VM,
                        ilt20: ilt20VM,
                        nll: nllVM,
                        pll: pllVM,
                        lncaam: lncaamVM,
                        lncaaf: lncaafVM,
                        vncaam: vncaamVM,
                        vncaaf: vncaafVM,
                        omihc: omihcVM,
                        owihc: owihcVM,
                        omb: ombVM,
                        owb: owbVM,
                        omc: omcVM,
                        owc: owcVM,
                        ffwc: ffwcVM,
                        ffwwc: ffwwcVM,
                        ffwcquefa: ffwcquefaVM,
                        conmebol: conmebolVM,
                        concacaf: concacafVM,
                        caf: cafVM,
                        afc: afcVM,
                        ofc: ofcVM
                    )
                }

            if enableNotch {
                Picker("Choose Display", selection: $notchScreenIndex) {
                    ForEach(Array(NSScreen.screens.enumerated()), id: \.offset) { index, screen in
                        Text(screen.localizedName)
                            .tag(index)
                    }
                }
                .onChange(of: notchScreenIndex) { newIndex in
                    let screens = NSScreen.screens
                    guard screens.indices.contains(newIndex) else { return }

                    let targetScreen = screens[newIndex]

                    Task {
                        await NotchViewModel.shared.notch?.updateScreen(on: targetScreen)
                    }
                }
            }

            Button {
                FavoritesManager.shared.dismissAutoPinnedGame(currentGameID)

                pinnedByNotch = false
                pinnedByMenubar = false

                currentTitle = ""
                currentGameID = ""
                currentGameState = ""

                previousGameState = nil

                Task {
                    if let notch = NotchViewModel.shared.notch {
                        await notch.hide()
                    }

                    NotchViewModel.shared.notch = nil

                    NotchViewModel.shared.game = nil
                    NotchViewModel.shared.racingCompetition = nil
                    NotchViewModel.shared.fightCompetition = nil
                    NotchViewModel.shared.tennisCompetition = nil

                    NotchViewModel.shared.currentGameID = ""
                    NotchViewModel.shared.currentGameState = ""
                    NotchViewModel.shared.previousGameState = ""
                }
            } label: {
                Text("Clear Set Game")
            }
            .keyboardShortcut("c")

            Divider()

            Button {
                updateManager.getUpdateData(manualCheck: true)
            } label: {
                Text("Check for Updates")
            }
            .keyboardShortcut("u")

            Button {
                SettingsWindowController.shared.showWindow()
            } label: {
                Text("Preferences")
            }
            .keyboardShortcut(",")

            Button {
                NSApplication.shared.terminate(nil)
            } label: {
                Text("Quit")
            }
            .keyboardShortcut("q")
        } label: {
            HStack {
                Image(systemName: "dot.radiowaves.left.and.right")
                Text(currentTitle)
            }
        }

        .commands {
            CommandGroup(after: .appInfo) {
                Button {
                    SettingsWindowController.shared.showWindow()
                } label: {
                    Label("Preferences", systemImage: "gear")
                }

                Button {
                    updateManager.getUpdateData(manualCheck: true)
                } label: {
                    Label("Check for Updates", systemImage: "gear.badge")
                }
            }

            CommandGroup(replacing: .help) {
                Button("MenuScores Help") {
                    if let url = URL(string: "https://github.com/daniyalmaster693/MenuScores#usage") {
                        NSWorkspace.shared.open(url)
                    }
                }

                Divider()

                Button("Feedback") {
                    if let url = URL(string: "https://github.com/daniyalmaster693/MenuScores/issues/new") {
                        NSWorkspace.shared.open(url)
                    }
                }

                Button("Changelog") {
                    if let url = URL(string: "https://github.com/daniyalmaster693/MenuScores/releases") {
                        NSWorkspace.shared.open(url)
                    }
                }

                Button("Website") {
                    if let url = URL(string: "https://menuscores.vercel.app") {
                        NSWorkspace.shared.open(url)
                    }
                }

                Button("Repository") {
                    if let url = URL(string: "https://github.com/daniyalmaster693/MenuScores") {
                        NSWorkspace.shared.open(url)
                    }
                }
            }
        }

//        MenuBarExtra(isInserted: $pinnedByMenubar) {
//            DetailedMenuBar()
//        } label: {
//            CompactMenuBar(menubarTitle: $menubartitle)
//        }
//        .menuBarExtraStyle(.window)
    }
}
