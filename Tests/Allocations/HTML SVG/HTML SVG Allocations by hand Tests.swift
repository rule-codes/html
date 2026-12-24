#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import CSS
    import HTML
    import HTML_SVG
    import SVG
    import Testing

    extension Allocations {
        @Test
        func `A drawing`() {
            // CEILING: the SVG it renders to bytes.
            Self.record("HTML.Drawing.init(_: () -> Content)", expected: 6) {
                Benchmark.consume(HTML.Drawing { SVG.path(d: "M9 4v16") })
            }
            let path = SVG.path(d: "M9 4v16")
            // CEILING: the SVG it renders to bytes.
            Self.record("HTML.Drawing.init(_: Content)", expected: 3) {
                Benchmark.consume(HTML.Drawing(path))
            }
            let drawing = HTML.Drawing { SVG.path(d: "M9 4v16") }
            Self.record("HTML.Drawing.body", expected: 0) { Benchmark.consume(drawing.body) }
        }

        @Test
        func `An image of a drawing`() {
            let path = SVG.path(d: "M9 4v16")
            // CEILING: the SVG it renders to bytes.
            Self.record("WHATWG.HTML.Image.Element.init(svg:alt:encoding:loading:)", expected: 34) {
                Benchmark.consume(WHATWG.HTML.Image.Element(svg: path, alt: "A line"))
            }
        }

        @Test
        func `A drawing with a style`() {
            let path = SVG.path(d: "M9 4v16")
            // CEILING: the inline style html-render adds to the view, with its text.
            Self.record("SVG.View.style(_:)", expected: 12) {
                Benchmark.consume(path.style { $0.opacity(0.5) })
            }
        }
    }
#endif
