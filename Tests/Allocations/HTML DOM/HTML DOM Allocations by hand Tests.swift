#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTML
    import HTML_DOM
    import Ordinal
    import Renderer
    import Renderer_Document
    import Testing

    extension Allocations {
        @Test
        func `A key and a live node`() {
            let identity = Renderer.Document.Identity("row")
            Self.record("HTML.DOM.Key.init(_:_:)", expected: 0) {
                Benchmark.consume(HTML.DOM.Key(identity, Ordinal(1)))
            }
            let key = HTML.DOM.Key(identity, Ordinal(1))
            Self.record("HTML.DOM.Live.init(node:name:key:)", expected: 0) {
                Benchmark.consume(HTML.DOM.Live(node: HTML.DOM.Node(1), name: "p", key: key))
            }
        }

        @Test
        func `The context of a sink`() {
            let sink = HTML.DOM.Sink(style: { _ in "s" })
            // CEILING: the closures of the render context, which capture the sink.
            Self.record("HTML.DOM.Sink.context", expected: 2) { Benchmark.consume(sink.context) }
        }

        @Test
        @MainActor
        func `A mount and its update`() {
            let host = HTML.DOM.Host(flush: { _ in }, schedule: {}, target: { HTML.DOM.Target() })
            // CEILING: the render of the view, its live nodes and the batch it flushes.
            Self.record("HTML.DOM.mount(in:host:_:)", expected: 26) {
                Benchmark.consume(HTML.DOM.mount(in: "#app", host: host) { HTML.Text("Text") })
            }
            let mount = HTML.DOM.mount(in: "#app", host: host) { HTML.Text("Text") }
            // CEILING: the render of the view, its live nodes and the batch it flushes.
            Self.record("HTML.DOM.Mount.update()", expected: 20) { mount.update() }
            HTML.DOM.Runtime.shared.unmount()
        }

        @Test
        @MainActor
        func `A timer`() {
            let runtime = HTML.DOM.Runtime.shared
            // CEILING: the timer kept in the runtime, with its closure.
            Self.record("HTML.DOM.Runtime.after(_:_:)", expected: 2) {
                runtime.after(.seconds(1)) {}
            }
        }

        @Test
        @MainActor
        func `The questions and the ends of a runtime`() {
            let runtime = HTML.DOM.Runtime.shared
            Self.record("HTML.DOM.Runtime.elapsed", expected: 0) { Benchmark.consume(runtime.elapsed) }
            Self.record("HTML.DOM.Runtime.listeners", expected: 0) { Benchmark.consume(runtime.listeners) }
            Self.record("HTML.DOM.Runtime.scheduled", expected: 0) { Benchmark.consume(runtime.scheduled) }
            Self.record("HTML.DOM.Runtime.tick()", expected: 0) { runtime.tick() }
            Self.record("HTML.DOM.Runtime.fire(_:)", expected: 0) { runtime.fire(0) }
            Self.record("HTML.DOM.Runtime.unmount()", expected: 0) { runtime.unmount() }
        }
    }
#endif
