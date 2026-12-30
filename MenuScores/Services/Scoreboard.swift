//
//  Scoreboard.swift
//  MenuScores
//
//  Created by Daniyal Master on 2025-05-03.
//

import Foundation

enum Scoreboard {
    enum Urls {
        static let nhl: () -> URL = {
            URL(
                string: "https://site.api.espn.com/apis/site/v2/sports/hockey/nhl/scoreboard"
            )!
        }

        static let hncaam: () -> URL = {
            URL(
                string:
                "https://site.api.espn.com/apis/site/v2/sports/hockey/mens-college-hockey/scoreboard"
            )!
        }

        static let hncaaf: () -> URL = {
            URL(
                string:
                "https://site.api.espn.com/apis/site/v2/sports/hockey/womens-college-hockey/scoreboard"
            )!
        }

        static let nba: () -> URL = {
            URL(
                string:
                "https://site.api.espn.com/apis/site/v2/sports/basketball/nba/scoreboard"
            )!
        }

        static let wnba: () -> URL = {
            URL(
                string:
                "https://site.api.espn.com/apis/site/v2/sports/basketball/wnba/scoreboard"
            )!
        }

        static let ncaam: () -> URL = {
            URL(
                string:
                "https://site.api.espn.com/apis/site/v2/sports/basketball/mens-college-basketball/scoreboard"
            )!
        }

        static let ncaaf: () -> URL = {
            URL(
                string:
                "https://site.api.espn.com/apis/site/v2/sports/basketball/womens-college-basketball/scoreboard"
            )!
        }

        static let snba: () -> URL = {
            URL(
                string:
                "https://site.api.espn.com/apis/site/v2/sports/basketball/nba-summer/scoreboard"

            )!
        }

        static let gnba: () -> URL = {
            URL(
                string:
                "https://site.api.espn.com/apis/site/v2/sports/basketball/nba-development/scoreboard"
            )!
        }

        static let nfl: () -> URL = {
            URL(
                string:
                "https://site.api.espn.com/apis/site/v2/sports/football/nfl/scoreboard"
            )!
        }

        static let afl: () -> URL = {
            URL(
                string:
                "https://site.api.espn.com/apis/site/v2/sports/australian-football/afl/scoreboard"
            )!
        }

        static let fncaa: () -> URL = {
            URL(
                string:
                "https://site.api.espn.com/apis/site/v2/sports/football/college-football/scoreboard?groups=80"
            )!
        }

        static let mlb: () -> URL = {
            URL(
                string:
                "https://site.api.espn.com/apis/site/v2/sports/baseball/mlb/scoreboard"
            )!
        }

        static let bncaa: () -> URL = {
            URL(
                string:
                "https://site.api.espn.com/apis/site/v2/sports/baseball/college-baseball/scoreboard"
            )!
        }

        static let sncaa: () -> URL = {
            URL(
                string:
                "https://site.api.espn.com/apis/site/v2/sports/baseball/college-softball/scoreboard"
            )!
        }

        static let f1: () -> URL = {
            URL(
                string:
                "https://site.web.api.espn.com/apis/personalized/v2/scoreboard/header?sport=racing&league=f1&dates=\(getCurrentYearMonth())"
            )!
        }

        static let nc: () -> URL = {
            URL(
                string:
                "https://site.web.api.espn.com/apis/personalized/v2/scoreboard/header?sport=racing&league=nascar-premier"
            )!
        }

        static let ncs: () -> URL = {
            URL(
                string:
                "https://site.web.api.espn.com/apis/personalized/v2/scoreboard/header?sport=racing&league=nascar-secondary"
            )!
        }

        static let nct: () -> URL = {
            URL(
                string:
                "https://site.web.api.espn.com/apis/personalized/v2/scoreboard/header?sport=racing&league=nascar-truck"
            )!
        }

        static let irl: () -> URL = {
            URL(
                string:
                "https://site.web.api.espn.com/apis/personalized/v2/scoreboard/header?sport=racing&league=irl"
            )!
        }

        static let pga: () -> URL = {
            URL(
                string:
                "https://site.api.espn.com/apis/site/v2/sports/golf/pga/scoreboard"
            )!
        }

        static let lpga: () -> URL = {
            URL(
                string:
                "https://site.api.espn.com/apis/site/v2/sports/golf/lpga/scoreboard"
            )!
        }

        static let uefa: () -> URL = {
            URL(
                string:
                "https://site.api.espn.com/apis/site/v2/sports/soccer/uefa.champions/scoreboard"
            )!
        }

        static let uefan: () -> URL = {
            URL(
                string:
                "https://site.api.espn.com/apis/site/v2/sports/soccer/uefa.nations/scoreboard"
            )!
        }

        static let euefa: () -> URL = {
            URL(
                string:
                "https://site.api.espn.com/apis/site/v2/sports/soccer/uefa.europa/scoreboard"
            )!
        }

        static let wuefa: () -> URL = {
            URL(
                string:
                "https://site.api.espn.com/apis/site/v2/sports/soccer/uefa.wchampions/scoreboard"
            )!
        }

        static let mls: () -> URL = {
            URL(
                string:
                "https://site.api.espn.com/apis/site/v2/sports/soccer/USA.1/scoreboard"
            )!
        }

        static let nwsl: () -> URL = {
            URL(
                string:
                "https://site.api.espn.com/apis/site/v2/sports/soccer/USA.NWSL/scoreboard"
            )!
        }

        static let mex: () -> URL = {
            URL(
                string:
                "https://site.api.espn.com/apis/site/v2/sports/soccer/MEX.1/scoreboard"
            )!
        }

        static let fra: () -> URL = {
            URL(
                string:
                "https://site.api.espn.com/apis/site/v2/sports/soccer/FRA.1/scoreboard"
            )!
        }

        static let ned: () -> URL = {
            URL(
                string:
                "https://site.api.espn.com/apis/site/v2/sports/soccer/NED.1/scoreboard"
            )!
        }

        static let por: () -> URL = {
            URL(
                string:
                "https://site.api.espn.com/apis/site/v2/sports/soccer/POR.1/scoreboard"
            )!
        }

        static let epl: () -> URL = {
            URL(
                string:
                "https://site.api.espn.com/apis/site/v2/sports/soccer/ENG.1/scoreboard"
            )!
        }

        static let wepl: () -> URL = {
            URL(
                string:
                "https://site.api.espn.com/apis/site/v2/sports/soccer/uefa.wchampions/scoreboard"
            )!
        }

        static let esp: () -> URL = {
            URL(
                string:
                "https://site.api.espn.com/apis/site/v2/sports/soccer/ESP.1/scoreboard"
            )!
        }

        static let ger: () -> URL = {
            URL(
                string:
                "https://site.api.espn.com/apis/site/v2/sports/soccer/GER.1/scoreboard"
            )!
        }

        static let ita: () -> URL = {
            URL(
                string:
                "https://site.api.espn.com/apis/site/v2/sports/soccer/ITA.1/scoreboard"
            )!
        }

        static let tur: () -> URL = {
            URL(
                string:
                "https://site.api.espn.com/apis/site/v2/sports/soccer/TUR.1/scoreboard"
            )!
        }

        static let bra1: () -> URL = {
            URL(
                string:
                "https://site.api.espn.com/apis/site/v2/sports/soccer/BRA.1/scoreboard"
            )!
        }

        static let bra2: () -> URL = {
            URL(
                string:
                "https://site.api.espn.com/apis/site/v2/sports/soccer/BRA.2/scoreboard"
            )!
        }

        static let ksa: () -> URL = {
            URL(
                string:
                "https://site.api.espn.com/apis/site/v2/sports/soccer/KSA.1/scoreboard"
            )!
        }

        static let atp: () -> URL = {
            URL(
                string:
                "https://site.api.espn.com/apis/site/v2/sports/tennis/atp/scoreboard"
            )!
        }

        static let wta: () -> URL = {
            URL(
                string:
                "https://site.api.espn.com/apis/site/v2/sports/tennis/wta/scoreboard"
            )!
        }

        static let ufc: () -> URL = {
            URL(
                string:
                "https://site.api.espn.com/apis/site/v2/sports/mma/ufc/scoreboard"
            )!
        }

        static let ipl: () -> URL = {
            URL(
                string:
                "https://site.web.api.espn.com/apis/personalized/v2/scoreboard/header?sport=cricket&league=8048"
            )!
        }

        static let psl: () -> URL = {
            URL(
                string:
                "https://site.web.api.espn.com/apis/personalized/v2/scoreboard/header?sport=cricket&league=8679"
            )!
        }

        static let lpl: () -> URL = {
            URL(
                string:
                "https://site.web.api.espn.com/apis/personalized/v2/scoreboard/header?sport=cricket&league=19572"
            )!
        }

        static let bpl: () -> URL = {
            URL(
                string:
                "https://site.web.api.espn.com/apis/personalized/v2/scoreboard/header?sport=cricket&league=8653"
            )!
        }

        static let cpl: () -> URL = {
            URL(
                string:
                "https://site.web.api.espn.com/apis/personalized/v2/scoreboard/header?sport=cricket&league=8623"
            )!
        }

        static let wpl: () -> URL = {
            URL(
                string:
                "https://site.web.api.espn.com/apis/personalized/v2/scoreboard/header?sport=cricket&league=21282"
            )!
        }

        static let bbl: () -> URL = {
            URL(
                string:
                "https://site.web.api.espn.com/apis/personalized/v2/scoreboard/header?sport=cricket&league=8044"
            )!
        }

        static let wbbl: () -> URL = {
            URL(
                string:
                "https://site.web.api.espn.com/apis/personalized/v2/scoreboard/header?sport=cricket&league=21284"
            )!
        }

        static let mlc: () -> URL = {
            URL(
                string:
                "https://site.web.api.espn.com/apis/personalized/v2/scoreboard/header?sport=cricket&league=21266"
            )!
        }

        static let thm100: () -> URL = {
            URL(
                string:
                "https://site.web.api.espn.com/apis/personalized/v2/scoreboard/header?sport=cricket&league=19601"
            )!
        }

        static let thw100: () -> URL = {
            URL(
                string:
                "https://site.web.api.espn.com/apis/personalized/v2/scoreboard/header?sport=cricket&league=21376"
            )!
        }

        static let sa20: () -> URL = {
            URL(
                string:
                "https://site.web.api.espn.com/apis/personalized/v2/scoreboard/header?sport=cricket&league=21275"
            )!
        }

        static let ilt20: () -> URL = {
            URL(
                string:
                "https://site.web.api.espn.com/apis/personalized/v2/scoreboard/header?sport=cricket&league=20921"
            )!
        }

        static let vb20: () -> URL = {
            URL(
                string:
                "https://site.web.api.espn.com/apis/personalized/v2/scoreboard/header?sport=cricket&league=8053"
            )!
        }

        static let abt10: () -> URL = {
            URL(
                string:
                "https://site.web.api.espn.com/apis/personalized/v2/scoreboard/header?sport=cricket&league=18522"
            )!
        }

        static let glct20: () -> URL = {
            URL(
                string:
                "https://site.web.api.espn.com/apis/personalized/v2/scoreboard/header?sport=cricket&league=18746"
            )!
        }

        static let cs60: () -> URL = {
            URL(
                string:
                "https://site.web.api.espn.com/apis/personalized/v2/scoreboard/header?sport=cricket&league=24139"
            )!
        }

        static let mss: () -> URL = {
            URL(
                string:
                "https://site.web.api.espn.com/apis/personalized/v2/scoreboard/header?sport=cricket&league=8654"
            )!
        }

        static let wss: () -> URL = {
            URL(
                string:
                "https://site.web.api.espn.com/apis/personalized/v2/scoreboard/header?sport=cricket&league=8199"
            )!
        }

        static let nll: () -> URL = {
            URL(
                string:
                "https://site.api.espn.com/apis/site/v2/sports/lacrosse/nll/scoreboard"
            )!
        }

        static let pll: () -> URL = {
            URL(
                string:
                "https://site.api.espn.com/apis/site/v2/sports/lacrosse/pll/scoreboard"
            )!
        }

        static let lncaam: () -> URL = {
            URL(
                string:
                "https://site.api.espn.com/apis/site/v2/sports/lacrosse/mens-college-lacrosse/scoreboard"
            )!
        }

        static let lncaaf: () -> URL = {
            URL(
                string:
                "https://site.api.espn.com/apis/site/v2/sports/lacrosse/womens-college-lacrosse/scoreboard"
            )!
        }

        static let vncaam: () -> URL = {
            URL(
                string:
                "https://site.api.espn.com/apis/site/v2/sports/volleyball/mens-college-volleyball/scoreboard"
            )!
        }

        static let vncaaf: () -> URL = {
            URL(
                string:
                "https://site.api.espn.com/apis/site/v2/sports/volleyball/womens-college-volleyball/scoreboard"
            )!
        }

        static let omihc: () -> URL = {
            URL(
                string:
                "https://site.api.espn.com/apis/site/v2/sports/hockey/olympics-mens-ice-hockey/scoreboard"
            )!
        }

        static let owihc: () -> URL = {
            URL(
                string:
                "https://site.api.espn.com/apis/site/v2/sports/hockey/olympics-womens-ice-hockey/scoreboard"
            )!
        }

        static let omb: () -> URL = {
            URL(
                string:
                "https://site.api.espn.com/apis/site/v2/sports/basketball/mens-olympics-basketball/scoreboard"
            )!
        }

        static let owb: () -> URL = {
            URL(
                string:
                "https://site.api.espn.com/apis/site/v2/sports/basketball/mens-olympics-basketball/scoreboard"
            )!
        }

        static let omc: () -> URL = {
            URL(
                string:
                "https://site.web.api.espn.com/apis/personalized/v2/scoreboard/header?sport=cricket&league=1481568"
            )!
        }

        static let owc: () -> URL = {
            URL(
                string:
                "https://site.web.api.espn.com/apis/personalized/v2/scoreboard/header?sport=cricket&league=1481569"
            )!
        }

        static let ffwc: () -> URL = {
            URL(
                string:
                "https://site.api.espn.com/apis/site/v2/sports/soccer/fifa.world/scoreboard"
            )!
        }

        static let ffwwc: () -> URL = {
            URL(
                string:
                "https://site.api.espn.com/apis/site/v2/sports/soccer/fifa.wwc/scoreboard"
            )!
        }

        static let ffwcquefa: () -> URL = {
            URL(
                string:
                "https://site.api.espn.com/apis/site/v2/sports/soccer/fifa.worldq.uefa/scoreboard"
            )!
        }

        static let concacaf: () -> URL = {
            URL(
                string:
                "https://site.api.espn.com/apis/site/v2/sports/soccer/fifa.worldq.concacaf/scoreboard"
            )!
        }

        static let caf: () -> URL = {
            URL(
                string:
                "https://site.api.espn.com/apis/site/v2/sports/soccer/fifa.worldq.caf/scoreboard"
            )!
        }

        static let conmebol: () -> URL = {
            URL(
                string:
                "https://site.api.espn.com/apis/site/v2/sports/soccer/fifa.worldq.conmebol/scoreboard"
            )!
        }

        static let afc: () -> URL = {
            URL(
                string:
                "https://site.api.espn.com/apis/site/v2/sports/soccer/fifa.worldq.afc/scoreboard"
            )!
        }

        static let ofc: () -> URL = {
            URL(
                string:
                "https://site.api.espn.com/apis/site/v2/sports/soccer/fifa.worldq.ofc/scoreboard"
            )!
        }

        static let iccmwc: () -> URL = {
            URL(
                string:
                "https://site.web.api.espn.com/apis/personalized/v2/scoreboard/header?sport=cricket&league=8039"
            )!
        }

        static let iccmt20: () -> URL = {
            URL(
                string:
                "https://site.web.api.espn.com/apis/personalized/v2/scoreboard/header?sport=cricket&league=8604"
            )!
        }

        static let icct: () -> URL = {
            URL(
                string:
                "https://site.web.api.espn.com/apis/personalized/v2/scoreboard/header?sport=cricket&league=8037"
            )!
        }

        static let icctc: () -> URL = {
            URL(
                string:
                "https://site.web.api.espn.com/apis/personalized/v2/scoreboard/header?sport=cricket&league=19430"
            )!
        }

        static let iwwc: () -> URL = {
            URL(
                string:
                "https://site.web.api.espn.com/apis/personalized/v2/scoreboard/header?sport=cricket&league=858	4"
            )!
        }

        static let iccwt20: () -> URL = {
            URL(
                string:
                "https://site.web.api.espn.com/apis/personalized/v2/scoreboard/header?sport=cricket&league=8634"
            )!
        }

        static let iccwc: () -> URL = {
            URL(
                string:
                "https://site.web.api.espn.com/apis/personalized/v2/scoreboard/header?sport=cricket&league=8674"
            )!
        }

        static let mat20: () -> URL = {
            URL(
                string:
                "https://site.web.api.espn.com/apis/personalized/v2/scoreboard/header?sport=cricket&league=20956"
            )!
        }

        static let wac: () -> URL = {
            URL(
                string:
                "https://site.web.api.espn.com/apis/personalized/v2/scoreboard/header?sport=cricket&league=8659"
            )!
        }
    }
}
