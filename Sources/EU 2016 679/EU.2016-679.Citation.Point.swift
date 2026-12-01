extension EU.`2016/679`.Citation {
    /// A point: numbered, as in the definitions of Article 4, or lettered, as in Article 6(1).
    public enum Point: Sendable, Hashable {
        case number(Int)
        case letter(Character)
    }
}

extension EU.`2016/679`.Citation.Point: CustomStringConvertible {
    /// The point in parentheses: `(7)`, `(a)`.
    public var description: String {
        switch self {
        case .number(let number): "(\(number))"
        case .letter(let letter): "(\(letter))"
        }
    }
}
