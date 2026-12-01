extension EU.`2016/679` {
    /// A provision of the regulation: an article, and optionally a paragraph of it and a point
    /// of that paragraph or of the article.
    ///
    /// Only this package's values make citations, so each one names a provision the regulation has.
    /// Article 4 has numbered points and no paragraphs, so its point (7) has article 4, no
    /// paragraph and point `.number(7)`; point (a) of Article 6(1) has article 6, paragraph 1 and
    /// point `.letter("a")`.
    public struct Citation: Sendable, Hashable {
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
    /// The short form EUR-Lex and the supervisory authorities use: `Article 6(1)(a)`, `Article 4(7)`.
    public var description: String {
        var text = "Article \(article)"
        if let paragraph { text += "(\(paragraph))" }
        if let point { text += point.description }
        return text
    }
}
