#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTML
    import HTML_Open_Graph
    import Open_Graph
    import Testing

    extension Allocations {
        @Test
        func `The Open Graph meta elements of a pair and of an object`() {
            let pair = OpenGraph.Pair("og:title", "The Rock")
            let url: IETF.RFC.`3986`.URI
            do { url = try IETF.RFC.`3986`.URI("https://example.com/") } catch { return }
            let object = OpenGraph.Object(title: "The Rock", kind: .website, images: [], url: url)
            // CEILING: the meta element and its content text.
            Self.record("WHATWG.HTML.Meta.Element.ogp(_:)", expected: 6) {
                Benchmark.consume(WHATWG.HTML.Meta.Element.ogp(pair))
                Benchmark.consume(WHATWG.HTML.Meta.Element.ogp(object))
            }
        }
    }
#endif
