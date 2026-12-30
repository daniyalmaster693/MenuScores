//
//  LeagueSettings.swift
//  MenuScores
//
//  Created by Daniyal Master on 2025-07-10.
//

import SwiftUI

struct LeagueSettingsView: View {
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
    @AppStorage("enableUEFA") private var enableUEFA = false
    @AppStorage("enableUEFAN") private var enableUEFAN = false
    @AppStorage("enableEUEFA") private var enableEUEFA = false
    @AppStorage("enableWUEFA") private var enableWUEFA = false
    @AppStorage("enableMEX") private var enableMEX = false
    @AppStorage("enableFRA") private var enableFRA = false
    @AppStorage("enableNED") private var enableNED = false
    @AppStorage("enablePOR") private var enablePOR = false
    @AppStorage("enableEPL") private var enableEPL = false
    @AppStorage("enableNWSL") private var enableNWSL = false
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
    @AppStorage("enablePSL") private var enablePSL = false
    @AppStorage("enableLPL") private var enableLPL = false
    @AppStorage("enableBPL") private var enableBPL = false
    @AppStorage("enableCPL") private var enableCPL = false
    @AppStorage("enableWPL") private var enableWPL = false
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

    // League Settings View

    var body: some View {
        VStack(spacing: 4) {
            Form {
                Section {
                    Toggle(isOn: $enableNHL) {
                        HStack {
                            Image(systemName: "hockey.puck")
                                .foregroundColor(.primary)
                            Text("NHL")
                        }
                    }

                    Toggle(isOn: $enableHNCAAM) {
                        HStack {
                            Image(systemName: "hockey.puck")
                                .foregroundColor(.primary)
                            Text("Men's College Hockey")
                        }
                    }

                    Toggle(isOn: $enableHNCAAF) {
                        HStack {
                            Image(systemName: "hockey.puck")
                                .foregroundColor(.primary)
                            Text("Women's College Hockey")
                        }
                    }
                } header: {
                    HStack(spacing: 4) {
                        HStack {
                            Text("Hockey")
                                .font(.headline)
                            Spacer()

                            Button(action: {
                                enableNHL = false
                                enableHNCAAM = false
                                enableHNCAAF = false
                                enableNBA = false
                                enableWNBA = false
                                enableNCAAM = false
                                enableNCAAF = false
                                enableSNBA = false
                                enableGNBA = false
                                enableNFL = false
                                enableFNCAA = false
                                enableMLB = false
                                enableBNCAA = false
                                enableSNCAA = false
                                enableF1 = false
                                enableNC = false
                                enableNCS = false
                                enableNCT = false
                                enableIRL = false
                                enablePGA = false
                                enableLPGA = false
                                enableUEFA = false
                                enableUEFAN = false
                                enableEUEFA = false
                                enableWUEFA = false
                                enableMLS = false
                                enableNWSL = false
                                enableMEX = false
                                enableFRA = false
                                enableNED = false
                                enablePOR = false
                                enableEPL = false
                                enableWEPL = false
                                enableESP = false
                                enableGER = false
                                enableITA = false
                                enableTUR = false
                                enableBRA1 = false
                                enableBRA2 = false
                                enableKSA = false
                                enableATP = false
                                enableWTA = false
                                enableUFC = false
                                enableIPL = false
                                enablePSL = false
                                enableLPL = false
                                enableBPL = false
                                enableCPL = false
                                enableWPL = false
                                enableBBL = false
                                enableWBBL = false
                                enableMLC = false
                                enableTHM100 = false
                                enableTHW100 = false
                                enableSA20 = false
                                enableILT20 = false
                                enableVB20 = false
                                enableABT10 = false
                                enableGLCT20 = false
                                enableCS60 = false
                                enableMSS = false
                                enableWSS = false
                                enableNLL = false
                                enablePLL = false
                                enableLNCAAM = false
                                enableLNCAAF = false
                                enableVNCAAM = false
                                enableVNCAAF = false
                                enableOMIHC = false
                                enableOWIHC = false
                                enableOMB = false
                                enableOWB = false
                                enableFFWC = false
                                enableFFWWC = false
                                enableFFWCQUEFA = false
                                enableCONCACAF = false
                                enableCONMEBOL = false
                                enableCAF = false
                                enableAFC = false
                                enableOFC = false
                                enableICCMWC = false
                                enableICCMT20 = false
                                enableICCT = false
                                enableICCTC = false
                                enableIWWC = false
                                enableICCWT20 = false
                                enableICCWC = false
                                enableMAT20 = false
                                enableWAC = false
                            }) {
                                HStack {
                                    Image(systemName: "xmark.circle")
                                    Text("Disable All")
                                }
                            }
                            .buttonStyle(.plain)
                            .foregroundColor(.secondary)
                            .font(.subheadline)
                        }
                    }
                }

                Section("Basketball") {
                    Toggle(isOn: $enableNBA) {
                        HStack {
                            Image(systemName: "basketball")
                                .foregroundColor(.primary)
                            Text("NBA")
                        }
                    }

                    Toggle(isOn: $enableWNBA) {
                        HStack {
                            Image(systemName: "basketball")
                                .foregroundColor(.primary)
                            Text("WNBA")
                        }
                    }

                    Toggle(isOn: $enableNCAAM) {
                        HStack {
                            Image(systemName: "basketball")
                                .foregroundColor(.primary)
                            Text("Men's College Basketball")
                        }
                    }

                    Toggle(isOn: $enableNCAAF) {
                        HStack {
                            Image(systemName: "basketball")
                                .foregroundColor(.primary)
                            Text("Women's College Basketball")
                        }
                    }

                    Toggle(isOn: $enableSNBA) {
                        HStack {
                            Image(systemName: "basketball")
                                .foregroundColor(.primary)
                            Text("NBA Summer")
                        }
                    }

                    Toggle(isOn: $enableGNBA) {
                        HStack {
                            Image(systemName: "basketball")
                                .foregroundColor(.primary)
                            Text("NBA G League")
                        }
                    }
                }

                Section("Football") {
                    Toggle(isOn: $enableNFL) {
                        HStack {
                            Image(systemName: "football")
                                .foregroundColor(.primary)
                            Text("NFL")
                        }
                    }

                    Toggle(isOn: $enableAFL) {
                        HStack {
                            Image(systemName: "football")
                                .foregroundColor(.primary)
                            Text("AFL")
                        }
                    }

                    Toggle(isOn: $enableFNCAA) {
                        HStack {
                            Image(systemName: "football")
                                .foregroundColor(.primary)
                            Text("College Football")
                        }
                    }
                }

                Section("Baseball") {
                    Toggle(isOn: $enableMLB) {
                        HStack {
                            Image(systemName: "baseball")
                                .foregroundColor(.primary)
                            Text("MLB")
                        }
                    }

                    Toggle(isOn: $enableBNCAA) {
                        HStack {
                            Image(systemName: "baseball")
                                .foregroundColor(.primary)
                            Text("College Baseball")
                        }
                    }

                    Toggle(isOn: $enableSNCAA) {
                        HStack {
                            Image(systemName: "baseball")
                                .foregroundColor(.primary)
                            Text("College Softball")
                        }
                    }
                }

                Section("Soccer") {
                    Toggle(isOn: $enableMLS) {
                        HStack {
                            Image(systemName: "soccerball")
                                .foregroundColor(.primary)
                            Text("MLS")
                        }
                    }

                    Toggle(isOn: $enableUEFA) {
                        HStack {
                            Image(systemName: "soccerball")
                                .foregroundColor(.primary)
                            Text("Champions League")
                        }
                    }

                    Toggle(isOn: $enableUEFAN) {
                        HStack {
                            Image(systemName: "soccerball")
                                .foregroundColor(.primary)
                            Text("UEFA Nations League")
                        }
                    }

                    Toggle(isOn: $enableEUEFA) {
                        HStack {
                            Image(systemName: "soccerball")
                                .foregroundColor(.primary)
                            Text("Europa Champions League")
                        }
                    }

                    Toggle(isOn: $enableWUEFA) {
                        HStack {
                            Image(systemName: "soccerball")
                                .foregroundColor(.primary)
                            Text("Women's Champions League")
                        }
                    }

                    Toggle(isOn: $enableEPL) {
                        HStack {
                            Image(systemName: "soccerball")
                                .foregroundColor(.primary)
                            Text("Premier League")
                        }
                    }

                    Toggle(isOn: $enableNWSL) {
                        HStack {
                            Image(systemName: "soccerball")
                                .foregroundColor(.primary)
                            Text("NWSL")
                        }
                    }

                    Toggle(isOn: $enableWEPL) {
                        HStack {
                            Image(systemName: "soccerball")
                                .foregroundColor(.primary)
                            Text("Women's Super League")
                        }
                    }

                    Toggle(isOn: $enableESP) {
                        HStack {
                            Image(systemName: "soccerball")
                                .foregroundColor(.primary)
                            Text("La Liga")
                        }
                    }

                    Toggle(isOn: $enableGER) {
                        HStack {
                            Image(systemName: "soccerball")
                                .foregroundColor(.primary)
                            Text("Bundesliga")
                        }
                    }

                    Toggle(isOn: $enableITA) {
                        HStack {
                            Image(systemName: "soccerball")
                                .foregroundColor(.primary)
                            Text("Serie A")
                        }
                    }

                    Toggle(isOn: $enableMEX) {
                        HStack {
                            Image(systemName: "soccerball")
                                .foregroundColor(.primary)
                            Text("Liga MX")
                        }
                    }

                    Toggle(isOn: $enableFRA) {
                        HStack {
                            Image(systemName: "soccerball")
                                .foregroundColor(.primary)
                            Text("Ligue 1")
                        }
                    }

                    Toggle(isOn: $enableNED) {
                        HStack {
                            Image(systemName: "soccerball")
                                .foregroundColor(.primary)
                            Text("Eredivisie")
                        }
                    }

                    Toggle(isOn: $enablePOR) {
                        HStack {
                            Image(systemName: "soccerball")
                                .foregroundColor(.primary)
                            Text("Primeira Liga")
                        }
                    }

                    Toggle(isOn: $enableTUR) {
                        HStack {
                            Image(systemName: "soccerball")
                                .foregroundColor(.primary)
                            Text("Turkish Super Lig")
                        }
                    }

                    Toggle(isOn: $enableBRA1) {
                        HStack {
                            Image(systemName: "soccerball")
                                .foregroundColor(.primary)
                            Text("Brazilian Serie A")
                        }
                    }

                    Toggle(isOn: $enableBRA2) {
                        HStack {
                            Image(systemName: "soccerball")
                                .foregroundColor(.primary)
                            Text("Brazilian Serie B")
                        }
                    }

                    Toggle(isOn: $enableKSA) {
                        HStack {
                            Image(systemName: "soccerball")
                                .foregroundColor(.primary)
                            Text("Saudi Pro League")
                        }
                    }
                }

                Section("Racing") {
                    Toggle(isOn: $enableF1) {
                        HStack {
                            Image(systemName: "flag.checkered")
                                .foregroundColor(.primary)
                            Text("F1")
                        }
                    }

                    Toggle(isOn: $enableNC) {
                        HStack {
                            Image(systemName: "flag.checkered")
                                .foregroundColor(.primary)
                            Text("Nascar Premier")
                        }
                    }

                    Toggle(isOn: $enableNCS) {
                        HStack {
                            Image(systemName: "flag.checkered")
                                .foregroundColor(.primary)
                            Text("Nascar Secondary")
                        }
                    }

                    Toggle(isOn: $enableNCT) {
                        HStack {
                            Image(systemName: "flag.checkered")
                                .foregroundColor(.primary)
                            Text("Nascar Truck")
                        }
                    }

                    Toggle(isOn: $enableIRL) {
                        HStack {
                            Image(systemName: "flag.checkered")
                                .foregroundColor(.primary)
                            Text("IndyCar")
                        }
                    }
                }

                Section("Golf") {
                    Toggle(isOn: $enablePGA) {
                        HStack {
                            Image(systemName: "figure.golf")
                                .foregroundColor(.primary)
                            Text("PGA")
                        }
                    }

                    Toggle(isOn: $enableLPGA) {
                        HStack {
                            Image(systemName: "figure.golf")
                                .foregroundColor(.primary)
                            Text("LPGA")
                        }
                    }
                }

                Section("Tennis") {
                    Toggle(isOn: $enableATP) {
                        HStack {
                            Image(systemName: "tennisball.fill")
                                .foregroundColor(.primary)
                            Text("ATP Tour")
                        }
                    }

                    Toggle(isOn: $enableWTA) {
                        HStack {
                            Image(systemName: "tennisball.fill")
                                .foregroundColor(.primary)
                            Text("WTA Tour")
                        }
                    }
                }

                Section("Fighting") {
                    Toggle(isOn: $enableUFC) {
                        HStack {
                            Image(systemName: "figure.boxing")
                                .foregroundColor(.primary)
                            Text("UFC")
                        }
                    }
                }

                Section("Cricket") {
                    Toggle(isOn: $enableIPL) {
                        HStack {
                            Image(systemName: "cricket.ball.fill")
                                .foregroundColor(.primary)
                            Text("IPL")
                        }
                    }

                    Toggle(isOn: $enableWPL) {
                        HStack {
                            Image(systemName: "cricket.ball.fill")
                                .foregroundColor(.primary)
                            Text("Women's Premier League")
                        }
                    }

                    Toggle(isOn: $enablePSL) {
                        HStack {
                            Image(systemName: "cricket.ball.fill")
                                .foregroundColor(.primary)
                            Text("Pakistan Super League")
                        }
                    }

                    Toggle(isOn: $enableLPL) {
                        HStack {
                            Image(systemName: "cricket.ball.fill")
                                .foregroundColor(.primary)
                            Text("Lanka Premier League")
                        }
                    }

                    Toggle(isOn: $enableBPL) {
                        HStack {
                            Image(systemName: "cricket.ball.fill")
                                .foregroundColor(.primary)
                            Text("Bangladesh Premier League")
                        }
                    }

                    Toggle(isOn: $enableCPL) {
                        HStack {
                            Image(systemName: "cricket.ball.fill")
                                .foregroundColor(.primary)
                            Text("Caribbean Premier League")
                        }
                    }

                    Toggle(isOn: $enableBBL) {
                        HStack {
                            Image(systemName: "cricket.ball.fill")
                                .foregroundColor(.primary)
                            Text("Big Bash League")
                        }
                    }

                    Toggle(isOn: $enableWBBL) {
                        HStack {
                            Image(systemName: "cricket.ball.fill")
                                .foregroundColor(.primary)
                            Text("Women's Big Bash League")
                        }
                    }

                    Toggle(isOn: $enableMLC) {
                        HStack {
                            Image(systemName: "cricket.ball.fill")
                                .foregroundColor(.primary)
                            Text("Major League Cricket")
                        }
                    }

                    Toggle(isOn: $enableTHM100) {
                        HStack {
                            Image(systemName: "cricket.ball.fill")
                                .foregroundColor(.primary)
                            Text("The Hundred Men's Competition")
                        }
                    }

                    Toggle(isOn: $enableTHW100) {
                        HStack {
                            Image(systemName: "cricket.ball.fill")
                                .foregroundColor(.primary)
                            Text("The Hundred Women's Competition")
                        }
                    }

                    Toggle(isOn: $enableSA20) {
                        HStack {
                            Image(systemName: "cricket.ball.fill")
                                .foregroundColor(.primary)
                            Text("SA20")
                        }
                    }

                    Toggle(isOn: $enableILT20) {
                        HStack {
                            Image(systemName: "cricket.ball.fill")
                                .foregroundColor(.primary)
                            Text("International League T20")
                        }
                    }

                    Toggle(isOn: $enableVB20) {
                        HStack {
                            Image(systemName: "cricket.ball.fill")
                                .foregroundColor(.primary)
                            Text("Vitality Blast T20")
                        }
                    }

                    Toggle(isOn: $enableABT10) {
                        HStack {
                            Image(systemName: "cricket.ball.fill")
                                .foregroundColor(.primary)
                            Text("Abu Dhabi T10")
                        }
                    }

                    Toggle(isOn: $enableGLCT20) {
                        HStack {
                            Image(systemName: "cricket.ball.fill")
                                .foregroundColor(.primary)
                            Text("Global T20 Canada")
                        }
                    }

                    Toggle(isOn: $enableCS60) {
                        HStack {
                            Image(systemName: "cricket.ball.fill")
                                .foregroundColor(.primary)
                            Text("Canada Super60")
                        }
                    }

                    Toggle(isOn: $enableMSS) {
                        HStack {
                            Image(systemName: "cricket.ball.fill")
                                .foregroundColor(.primary)
                            Text("Men's Super Smash")
                        }
                    }

                    Toggle(isOn: $enableWSS) {
                        HStack {
                            Image(systemName: "cricket.ball.fill")
                                .foregroundColor(.primary)
                            Text("Women's Super Smash")
                        }
                    }
                }

                Section("Lacrosse") {
                    Toggle(isOn: $enableNLL) {
                        HStack {
                            Image(systemName: "figure.lacrosse")
                                .foregroundColor(.primary)
                            Text("NLL")
                        }
                    }

                    Toggle(isOn: $enablePLL) {
                        HStack {
                            Image(systemName: "figure.lacrosse")
                                .foregroundColor(.primary)
                            Text("PLL")
                        }
                    }

                    Toggle(isOn: $enableLNCAAM) {
                        HStack {
                            Image(systemName: "figure.lacrosse")
                                .foregroundColor(.primary)
                            Text("Men's College Lacrosse")
                        }
                    }

                    Toggle(isOn: $enableLNCAAF) {
                        HStack {
                            Image(systemName: "figure.lacrosse")
                                .foregroundColor(.primary)
                            Text("Women's College Lacrosse")
                        }
                    }
                }

                Section("Volleyball") {
                    Toggle(isOn: $enableVNCAAM) {
                        HStack {
                            Image(systemName: "volleyball")
                                .foregroundColor(.primary)
                            Text("Men's College Volleyball")
                        }
                    }

                    Toggle(isOn: $enableVNCAAF) {
                        HStack {
                            Image(systemName: "volleyball")
                                .foregroundColor(.primary)
                            Text("Women's College Volleyball")
                        }
                    }
                }

                Section("Olympics") {
                    Toggle(isOn: $enableOMIHC) {
                        HStack {
                            Image(systemName: "medal")
                                .foregroundColor(.primary)
                            Text("Men's Olympic Ice Hockey")
                        }
                    }

                    Toggle(isOn: $enableOWIHC) {
                        HStack {
                            Image(systemName: "medal")
                                .foregroundColor(.primary)
                            Text("Women's Olympic Ice Hockey")
                        }
                    }

                    Toggle(isOn: $enableOMB) {
                        HStack {
                            Image(systemName: "medal")
                                .foregroundColor(.primary)
                            Text("Men's Olympic Basketball")
                        }
                    }

                    Toggle(isOn: $enableOWB) {
                        HStack {
                            Image(systemName: "medal")
                                .foregroundColor(.primary)
                            Text("Women's Olympic Basketball")
                        }
                    }

                    Toggle(isOn: $enableOMC) {
                        HStack {
                            Image(systemName: "medal")
                                .foregroundColor(.primary)
                            Text("Men's Olympic Cricket")
                        }
                    }

                    Toggle(isOn: $enableOWC) {
                        HStack {
                            Image(systemName: "medal")
                                .foregroundColor(.primary)
                            Text("Women's Olympic Cricket")
                        }
                    }
                }

                Section("FIFA World Cup") {
                    Toggle(isOn: $enableFFWC) {
                        HStack {
                            Image(systemName: "trophy")
                                .foregroundColor(.primary)
                            Text("FIFA World Cup")
                        }
                    }

                    Toggle(isOn: $enableFFWWC) {
                        HStack {
                            Image(systemName: "trophy")
                                .foregroundColor(.primary)
                            Text("FIFA Women's World Cup")
                        }
                    }

                    Toggle(isOn: $enableFFWCQUEFA) {
                        HStack {
                            Image(systemName: "trophy")
                                .foregroundColor(.primary)
                            Text("FIFA World Cup UEFA Qualifiers")
                        }
                    }

                    Toggle(isOn: $enableCONMEBOL) {
                        HStack {
                            Image(systemName: "trophy")
                                .foregroundColor(.primary)
                            Text("FIFA World Cup COMEBOL Qualifiers")
                        }
                    }

                    Toggle(isOn: $enableCONCACAF) {
                        HStack {
                            Image(systemName: "trophy")
                                .foregroundColor(.primary)
                            Text("FIFA World Cup CONCACAF Qualifiers")
                        }
                    }

                    Toggle(isOn: $enableCAF) {
                        HStack {
                            Image(systemName: "trophy")
                                .foregroundColor(.primary)
                            Text("FIFA World Cup African Qualifiers")
                        }
                    }

                    Toggle(isOn: $enableAFC) {
                        HStack {
                            Image(systemName: "trophy")
                                .foregroundColor(.primary)
                            Text("FIFA World Cup Asian Qualifiers")
                        }
                    }

                    Toggle(isOn: $enableOFC) {
                        HStack {
                            Image(systemName: "trophy")
                                .foregroundColor(.primary)
                            Text("FIFA World Cup Oceanian Qualifiers")
                        }
                    }
                }

                Section("ICC Tournaments") {
                    Toggle(isOn: $enableICCMWC) {
                        HStack {
                            Image(systemName: "rosette")
                                .foregroundColor(.primary)
                            Text("ICC Cricket World Cup")
                        }
                    }

                    Toggle(isOn: $enableICCMT20) {
                        HStack {
                            Image(systemName: "rosette")
                                .foregroundColor(.primary)
                            Text("ICC Men's T20 World Cup")
                        }
                    }

                    Toggle(isOn: $enableICCT) {
                        HStack {
                            Image(systemName: "rosette")
                                .foregroundColor(.primary)
                            Text("ICC Champions Trophy")
                        }
                    }

                    Toggle(isOn: $enableICCTC) {
                        HStack {
                            Image(systemName: "rosette")
                                .foregroundColor(.primary)
                            Text("ICC World Test Championship")
                        }
                    }

                    Toggle(isOn: $enableIWWC) {
                        HStack {
                            Image(systemName: "rosette")
                                .foregroundColor(.primary)
                            Text("ICC Women's World Cup")
                        }
                    }

                    Toggle(isOn: $enableICCWT20) {
                        HStack {
                            Image(systemName: "rosette")
                                .foregroundColor(.primary)
                            Text("ICC Women's T20 Cup")
                        }
                    }

                    Toggle(isOn: $enableICCWC) {
                        HStack {
                            Image(systemName: "rosette")
                                .foregroundColor(.primary)
                            Text("ICC Women's Championship")
                        }
                    }

                    Toggle(isOn: $enableMAT20) {
                        HStack {
                            Image(systemName: "rosette")
                                .foregroundColor(.primary)
                            Text("Men's T20 Asia Cup")
                        }
                    }

                    Toggle(isOn: $enableWAC) {
                        HStack {
                            Image(systemName: "rosette")
                                .foregroundColor(.primary)
                            Text("Women's Asia Cup")
                        }
                    }
                }
            }
        }
        .formStyle(.grouped)
    }
}
