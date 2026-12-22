#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTML_DOM
    import WHATWG_HTML_Render
    import Ordinal
    import Renderer
    import Renderer_Document
    import Testing
    import WHATWG_DOM

    extension Allocations {
        static func byHandBatch() -> (WHATWG.HTML.DOM.Batch, WHATWG.HTML.DOM.Node) {
            var batch = WHATWG.HTML.DOM.Batch()
            let node = batch.element("p")
            let released = (0..<8).map { _ in batch.element("p") }
            for node in released { batch.release(node) }
            for _ in released { _ = batch.element("p") }
            batch.style(String(repeating: "x", count: 4096))
            _ = batch.drain()
            return (batch, node)
        }

        @Test
        func `Writes into a batch with room`() {
            var (batch, node) = Self.byHandBatch()
            Self.record("WHATWG.HTML.DOM.Batch.attribute(_:_:on:)", expected: 0) {
                batch.attribute("class", "on", on: node)
            }
            (batch, node) = Self.byHandBatch()
            Self.record("WHATWG.HTML.DOM.Batch.clear(_:)", expected: 0) { batch.clear(node) }
            (batch, node) = Self.byHandBatch()
            Self.record("WHATWG.HTML.DOM.Batch.insert(_:into:before:)", expected: 0) {
                batch.insert(node, into: node, before: nil)
            }
            (batch, node) = Self.byHandBatch()
            Self.record("WHATWG.HTML.DOM.Batch.release(_:)", expected: 0) { batch.release(node) }
            (batch, node) = Self.byHandBatch()
            Self.record("WHATWG.HTML.DOM.Batch.remove(_:)", expected: 0) { batch.remove(node) }
            (batch, node) = Self.byHandBatch()
            Self.record("WHATWG.HTML.DOM.Batch.style(_:)", expected: 0) { batch.style("p{margin:0}") }
            (batch, node) = Self.byHandBatch()
            Self.record("WHATWG.HTML.DOM.Batch.checked(_:on:)", expected: 0) { batch.checked(.checked, on: node) }
            (batch, node) = Self.byHandBatch()
            Self.record("WHATWG.HTML.DOM.Batch.listen(_:_:on:)", expected: 0) { batch.listen(.click, 1, on: node) }
            (batch, node) = Self.byHandBatch()
            Self.record("WHATWG.HTML.DOM.Batch.ignore(_:_:on:)", expected: 0) { batch.ignore(.click, 1, on: node) }
        }

        @Test
        func `A key and a live node`() {
            let identity = Renderer.Document.Identity("row")
            Self.record("WHATWG.HTML.DOM.Key.init(_:_:)", expected: 0) {
                Benchmark.consume(WHATWG.HTML.DOM.Key(identity, Ordinal(1)))
            }
            let key = WHATWG.HTML.DOM.Key(identity, Ordinal(1))
            Self.record("WHATWG.HTML.DOM.Live.init(node:name:key:)", expected: 0) {
                Benchmark.consume(WHATWG.HTML.DOM.Live(node: WHATWG.HTML.DOM.Node(1), name: "p", key: key))
            }
        }

        @Test
        func `The context of a sink`() {
            let sink = WHATWG.HTML.DOM.Sink(style: { _ in "s" })
            // CEILING: the closures of the render context, which capture the sink.
            Self.record("WHATWG.HTML.DOM.Sink.context", expected: 2) { Benchmark.consume(sink.context) }
        }

        @Test
        func `A mount and its update`() {
            let host = WHATWG.HTML.DOM.Host(flush: { _ in }, schedule: {}, target: { WHATWG.HTML.DOM.Target() })
            // CEILING: the render of the view, its live nodes and the batch it flushes.
            Self.record("WHATWG.HTML.DOM.mount(in:host:_:)", expected: 26) {
                Benchmark.consume(WHATWG.HTML.DOM.mount(in: "#app", host: host) { WHATWG.HTML.Text("Text") })
            }
            let mount = WHATWG.HTML.DOM.mount(in: "#app", host: host) { WHATWG.HTML.Text("Text") }
            // CEILING: the render of the view, its live nodes and the batch it flushes.
            Self.record("WHATWG.HTML.DOM.Mount.update()", expected: 20) { mount.update() }
            unsafe WHATWG.HTML.DOM.Runtime.shared.unmount()
        }

        @Test
        func `A timer`() {
            let runtime = unsafe WHATWG.HTML.DOM.Runtime.shared
            // CEILING: the timer kept in the runtime, with its closure.
            Self.record("WHATWG.HTML.DOM.Runtime.after(_:_:)", expected: 2) {
                runtime.after(.seconds(1)) {}
            }
        }
    }
#endif
