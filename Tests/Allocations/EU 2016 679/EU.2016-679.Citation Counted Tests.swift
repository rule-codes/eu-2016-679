#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import EU_2016_679
    import Testing

    extension Allocations {

        @Test
        func `EU 2016-679 Citation description`() {
            let citation = EU.`2016/679`.Basis.`legitimate interests`.citation
            Self.record("EU.`2016/679`.Citation.description", expected: 0) {
                Benchmark.consume(citation.description)
            }
        }
    }
#endif
