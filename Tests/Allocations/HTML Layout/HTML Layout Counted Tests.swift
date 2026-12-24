#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import CSS
    import HTML
    import HTML_CSS
    import HTML_Layout
    import Layout
    import Testing
    import W3C_CSS
    import W3C_CSS_Values

    extension Allocations {
        @Test
        func `Stack and grid layouts`() {
            let stack = HTML.Layout.horizontal { HTML.Text("a") }
            let grid = HTML.Layout.grid(columns: .count(3)) { HTML.Text("a") }
            Self.record("HTML.Layout.vertical(alignment:spacing:content:)", expected: 0) {
                Benchmark.consume(HTML.Layout.vertical(alignment: .center) { HTML.Text("a") })
            }
            Self.record("HTML.Layout.horizontal(alignment:spacing:content:)", expected: 0) {
                Benchmark.consume(HTML.Layout.horizontal(spacing: 0) { HTML.Text("a") })
            }
            Self.record("HTML.Layout.grid(columns:spacing:content:)", expected: 0) {
                Benchmark.consume(HTML.Layout.grid(columns: .count(2)) { HTML.Text("a") })
            }
            Self.record("HTML.Layout.Stack.init(_:)", expected: 0) {
                Benchmark.consume(HTML.Layout.Stack(stack.layout))
            }
            Self.record("HTML.Layout.Grid.init(_:)", expected: 0) {
                Benchmark.consume(HTML.Layout.Grid(grid.layout))
            }
            Self.record("HTML.Layout.Stack.body", expected: 17) { Benchmark.consume(stack.body) }
            Self.record("HTML.Layout.Grid.body", expected: 28) { Benchmark.consume(grid.body) }
        }
    }
#endif
