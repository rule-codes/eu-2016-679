extension EU.`2016/679` {
    @frozen public struct Citation: Sendable, Hashable {
        public let article: Int
        public let paragraph: Int?
        public let point: Point?

        internal init(article: Int, paragraph: Int? = nil, point: Point? = nil) {
            self.article = article
            self.paragraph = paragraph
            self.point = point
        }
    }
}

extension EU.`2016/679`.Citation: CustomStringConvertible {
    public var description: String {
        var text = "Article \(article)"
        if let paragraph { text += "(\(paragraph))" }
        if let point { text += point.description }
        return text
    }
}
