import Foundation

public enum ChampionSearch {
    private static let aliases = [
        "mf": "missfortune", "j4": "jarvaniv", "tf": "twistedfate",
        "ww": "warwick", "lb": "leblanc", "gp": "gangplank",
        "asol": "aurelionsol",
        "ks": "ksante", "tk": "tahmkench", "yi": "masteryi"
    ]

    public static func results(for query: String, in champions: [ChampionOption]) -> [ChampionOption] {
        let normalize = AugmentRecognition.normalized
        let term = normalize(query)
        guard !term.isEmpty else { return champions }

        var exact = [ChampionOption]()
        var prefixes = [ChampionOption]()
        var partial = [ChampionOption]()
        for champion in champions {
            let id = normalize(champion.id)
            let name = normalize(champion.name)
            if id == term || name == term || aliases[term] == id {
                exact.append(champion)
            } else if id.hasPrefix(term) || name.hasPrefix(term) {
                prefixes.append(champion)
            } else if id.contains(term) || name.contains(term) {
                partial.append(champion)
            }
        }
        return exact + prefixes + partial
    }
}
