extension EU.`2016/679` {
    @frozen public enum Role: String, Sendable, Hashable, CaseIterable {
        case controller

        case processor
    }
}

extension EU.`2016/679`.Role {
    public var citation: EU.`2016/679`.Citation {
        switch self {
        case .controller: EU.`2016/679`.Citation(article: 4, point: .number(7))
        case .processor: EU.`2016/679`.Citation(article: 4, point: .number(8))
        }
    }
}
