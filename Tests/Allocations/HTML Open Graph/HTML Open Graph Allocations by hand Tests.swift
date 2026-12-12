#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTML
    import HTML_Open_Graph
    import IETF_RFC_3986
    import Ogp_Open_Graph
    import Testing

    extension Allocations {
        @Test
        func `The Open Graph meta elements of a pair and of an object`() {
            let pair = Ogp.OpenGraph.Pair("og:title", "The Rock")
            guard let url = try? IETF.RFC.`3986`.URI("https://example.com/") else { return }
            let object = Ogp.OpenGraph.Object(title: "The Rock", kind: .website, images: [], url: url)
            // CEILING: the meta element and its content text.
            Self.record("HTML.Meta.Element.ogp(_:)", expected: 6) {
                Benchmark.consume(HTML.Meta.Element.ogp(pair))
                Benchmark.consume(HTML.Meta.Element.ogp(object))
            }
        }
    }
#endif
