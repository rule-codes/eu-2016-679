extension EU.`2016/679` {
    /// A lawful basis for processing personal data: one of points (a) to (f) of Article 6(1).
    ///
    /// The raw value is the basis's stable spelling, lower-case words joined by hyphens.
    public enum Basis: String, Sendable, Hashable, CaseIterable {
        /// Point (a): the data subject has given consent to the processing for one or more
        /// specific purposes.
        case consent

        /// Point (b): the processing is necessary for the performance of a contract to which the
        /// data subject is party, or to take steps at their request before entering into one.
        case contract

        /// Point (c): the processing is necessary for compliance with a legal obligation to which
        /// the controller is subject.
        case `legal obligation` = "legal-obligation"

        /// Point (d): the processing is necessary to protect the vital interests of the data
        /// subject or of another natural person.
        case `vital interests` = "vital-interests"

        /// Point (e): the processing is necessary for the performance of a task carried out in the
        /// public interest or in the exercise of official authority vested in the controller.
        case `public task` = "public-task"

        /// Point (f): the processing is necessary for the purposes of the legitimate interests
        /// pursued by the controller or by a third party, except where the data subject's
        /// interests or fundamental rights and freedoms override them.
        case `legitimate interests` = "legitimate-interests"
    }
}

extension EU.`2016/679`.Basis {
    /// The point of Article 6(1) that states this basis.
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
