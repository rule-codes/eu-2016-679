import Testing

@testable import EU_2016_679

enum `EU.2016-679.Citation Tests` {}

extension `EU.2016-679.Citation Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `EU.2016-679.Citation Tests`.Test.Unit {

    @Test
    func `a citation is written in the short form`() {
        #expect(EU.`2016/679`.Basis.`legitimate interests`.citation.description == "Article 6(1)(f)")
        #expect(EU.`2016/679`.Role.processor.citation.description == "Article 4(8)")
    }

    @Test
    func `a point is written in parentheses`() {
        #expect(EU.`2016/679`.Citation.Point.letter("a").description == "(a)")
        #expect(EU.`2016/679`.Citation.Point.number(7).description == "(7)")
    }

    @Test
    func `citations of different provisions differ`() {
        let all = EU.`2016/679`.Basis.allCases.map(\.citation) + EU.`2016/679`.Role.allCases.map(\.citation)
        #expect(Set(all).count == all.count)
    }
}

extension `EU.2016-679.Citation Tests`.Test.Unit {

    @Test
    func `a paragraph and a point with the same text are different citations`() {
        let paragraph = EU.`2016/679`.Citation(article: 6, paragraph: 1)
        let point = EU.`2016/679`.Citation(article: 6, point: .number(1))
        #expect(paragraph.description == point.description)
        #expect(paragraph != point)
    }
}
