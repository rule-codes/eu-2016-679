extension EU.`2016/679`.Citation {
    @frozen public enum Point: Sendable, Hashable {
        case number(Int)
        case letter(Character)
    }
}

extension EU.`2016/679`.Citation.Point: CustomStringConvertible {
    public var description: String {
        switch self {
        case .number(let number): "(\(number))"
        case .letter(let letter): "(\(letter))"
        }
    }
}
