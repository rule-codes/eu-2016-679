extension EU.`2016/679` {
    @frozen public enum Basis: String, Sendable, Hashable, CaseIterable {
        case consent

        case contract

        case `legal obligation` = "legal-obligation"

        case `vital interests` = "vital-interests"

        case `public task` = "public-task"

        case `legitimate interests` = "legitimate-interests"
    }
}

extension EU.`2016/679`.Basis {
    public var citation: EU.`2016/679`.Citation {
        let letter: Character =
            switch self {
            case .consent: "a"
            case .contract: "b"
            case .`legal obligation`: "c"
            case .`vital interests`: "d"
            case .`public task`: "e"
            case .`legitimate interests`: "f"
            }
        return EU.`2016/679`.Citation(article: 6, paragraph: 1, point: .letter(letter))
    }
}

extension EU.`2016/679`.Basis: CustomStringConvertible {
    public var description: String { rawValue }
}
