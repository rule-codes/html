#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import CSS
    import HTML
    import HTML_CSS
    import Testing

    extension Allocations {
        static let byHandColor = CSS.Color(light: .hex("ffffff"), dark: .hex("000000"))

        @Test
        func `A view with a style and a gradient`() {
            let view = HTML.p { "Text" }
            // CEILING: the inline style html-render adds to the view, with its text.
            Self.record("HTML.View.style(_:)", expected: 21) {
                Benchmark.consume(view.style { $0.width(.px(40)) })
            }
            // CEILING: the inline style html-render adds to the view, with its text.
            Self.record("HTML.View.gradient(bottom:top:)", expected: 20) {
                Benchmark.consume(view.gradient(bottom: Self.byHandColor, top: Self.byHandColor))
            }
            // CEILING: the inline style html-render adds to the view, with its text.
            Self.record("HTML.View.gradient(bottom:middle:top:)", expected: 20) {
                Benchmark.consume(view.gradient(bottom: Self.byHandColor, middle: Self.byHandColor, top: Self.byHandColor))
            }
        }
    }
#endif
