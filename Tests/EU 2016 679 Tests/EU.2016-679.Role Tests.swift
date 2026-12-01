import EU_2016_679
import Testing

enum `EU.2016-679.Role Tests` {}

extension `EU.2016-679.Role Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `EU.2016-679.Role Tests`.Test.Unit {

    @Test
    func `controller and processor are points (7) and (8) of Article 4`() {
        #expect(EU.`2016/679`.Role.allCases == [.controller, .processor])
        let citations = EU.`2016/679`.Role.allCases.map(\.citation)
        #expect(citations.allSatisfy { $0.article == 4 && $0.paragraph == nil })
        #expect(citations.map(\.point) == [.number(7), .number(8)])
        #expect(
            EU.`2016/679`.Role.allCases.map(\.citation.description) == ["Article 4(7)", "Article 4(8)"]
        )
    }

    @Test(arguments: EU.`2016/679`.Role.allCases)
    func `each role round trips through its stable spelling`(role: EU.`2016/679`.Role) {
        #expect(EU.`2016/679`.Role(rawValue: role.rawValue) == role)
    }

    @Test(arguments: ["", "Controller", "joint-controller", "data-processor"])
    func `any other spelling is refused`(spelling: String) {
        #expect(EU.`2016/679`.Role(rawValue: spelling) == nil)
    }
}
