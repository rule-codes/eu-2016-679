extension EU.`2016/679` {
    /// The role a person or body has in processing personal data, as Article 4 defines it.
    ///
    /// The raw value is the role's stable spelling.
    public enum Role: String, Sendable, Hashable, CaseIterable {
        /// Article 4(7): the natural or legal person, public authority, agency or other body which,
        /// alone or jointly with others, determines the purposes and means of the processing.
        case controller

        /// Article 4(8): a natural or legal person, public authority, agency or other body which
        /// processes personal data on behalf of the controller.
        case processor
    }
}

extension EU.`2016/679`.Role {
    /// The point of Article 4 that defines this role.
    public var citation: EU.`2016/679`.Citation {
        switch self {
        case .controller: EU.`2016/679`.Citation(article: 4, point: .number(7))
        case .processor: EU.`2016/679`.Citation(article: 4, point: .number(8))
        }
    }
}
