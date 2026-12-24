#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTML
    import HTML_CSS
    import Testing
    import W3C_CSS
    import WHATWG_HTML

    extension Allocations {
        @Test
        func `An inline style boxes the view it styles`() {
            Self.record("HTML.View.inlineStyle(_:_:)", expected: 1) {
                Benchmark.consume(
                    "a".inlineStyle(HTML.Style.Named.self, .inherit)
                        as HTML.Styled<String, HTML.Style.Global<HTML.Style.Named>>
                )
            }
        }
    }
#endif
