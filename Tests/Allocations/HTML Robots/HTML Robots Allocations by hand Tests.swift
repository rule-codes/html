#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Google_Robots_Meta_Tag
    import HTML
    import HTML_Robots
    import Testing

    extension Allocations {
        @Test
        func `A robots meta element`() {
            let tag = Google.RobotsMetaTag([.noindex, .nofollow])
            // CEILING: the meta element and its content text.
            Self.record("WHATWG.HTML.Meta.Element.robots(_:)", expected: 2) {
                Benchmark.consume(WHATWG.HTML.Meta.Element.robots(tag))
            }
        }
    }
#endif
