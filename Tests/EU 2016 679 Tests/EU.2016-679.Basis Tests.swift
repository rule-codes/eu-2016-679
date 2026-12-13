import EU_2016_679
import Testing

enum `EU.2016-679.Basis Tests` {}

extension `EU.2016-679.Basis Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `EU.2016-679.Basis Tests`.Test.Unit {

    @Test
    func `the six bases are points (a) to (f) of Article 6(1), in order`() {
        let citations = EU.`2016/679`.Basis.allCases.map(\.citation)
        #expect(citations.allSatisfy { $0.article == 6 && $0.paragraph == 1 })
        #expect(citations.map(\.point) == ["a", "b", "c", "d", "e", "f"].map { .letter($0) })
        #expect(
            EU.`2016/679`.Basis.allCases.map(\.citation.description) == [
                "Article 6(1)(a)", "Article 6(1)(b)", "Article 6(1)(c)",
                "Article 6(1)(d)", "Article 6(1)(e)", "Article 6(1)(f)",
            ]
        )
    }

    @Test
    func `each basis has its stable spelling`() {
        #expect(
            EU.`2016/679`.Basis.allCases.map(\.rawValue) == [
                "consent", "contract", "legal-obligation",
                "vital-interests", "public-task", "legitimate-interests",
            ]
        )
    }

    @Test(arguments: EU.`2016/679`.Basis.allCases)
    func `a basis is described by its stable spelling`(basis: EU.`2016/679`.Basis) {
        #expect(basis.description == basis.rawValue)
    }

    @Test(arguments: EU.`2016/679`.Basis.allCases)
    func `each basis round trips through its stable spelling`(basis: EU.`2016/679`.Basis) {
        #expect(EU.`2016/679`.Basis(rawValue: basis.rawValue) == basis)
    }

    @Test(arguments: ["", "Consent", "legal obligation", "legal_obligation", "a", "6(1)(a)"])
    func `any other spelling is refused`(spelling: String) {
        #expect(EU.`2016/679`.Basis(rawValue: spelling) == nil)
    }
}
