#if Memory
    import Byte
    @testable import HTML_DOM
    import HTML_DOM_Test_Support
    import Testing

    extension `HTML.DOM Tests` {
        @MainActor
        @Suite
        struct `A batch records DOM changes as one command buffer` {}
    }

    extension `HTML.DOM Tests`.`A batch records DOM changes as one command buffer` {

        @Test
        func `a batch builds a tree in one flush`() {
            HTML.DOM.Runtime.shared.unmount()
            let memory = HTML.DOM.Memory()
            var batch = HTML.DOM.Batch()
            let root = batch.select("#app")
            let button = batch.element("button")
            batch.attribute("id", "go", on: button)
            let label = batch.text("Go")
            batch.insert(label, into: button, before: nil)
            batch.insert(button, into: root, before: nil)
            memory.apply(batch.drain())
            #expect(memory.html == #"<button id="go">Go</button>"#)
            #expect(memory.flushes == 1)
            #expect(batch.isEmpty)
        }

        @Test
        func `insert before an anchor puts the child in front of it`() {
            HTML.DOM.Runtime.shared.unmount()
            let memory = HTML.DOM.Memory()
            var batch = HTML.DOM.Batch()
            let root = batch.select("#app")
            let a = batch.element("a")
            let b = batch.element("b")
            batch.insert(b, into: root, before: nil)
            batch.insert(a, into: root, before: b)
            memory.apply(batch.drain())
            #expect(memory.html == "<a></a><b></b>")
        }

        @Test
        func `a removed node's id is reused`() {
            HTML.DOM.Runtime.shared.unmount()
            var batch = HTML.DOM.Batch()
            let first = batch.element("p")
            batch.remove(first)
            let second = batch.element("p")
            #expect(first == second)
        }

        @Test
        func `a released node's id is reused`() {
            HTML.DOM.Runtime.shared.unmount()
            var batch = HTML.DOM.Batch()
            let first = batch.element("p")
            batch.release(first)
            #expect(batch.text("a") == first)
        }

        @Test
        func `attributes, properties, text data and unset round-trip`() {
            HTML.DOM.Runtime.shared.unmount()
            let memory = HTML.DOM.Memory()
            var batch = HTML.DOM.Batch()
            let root = batch.select("#app")
            let input = batch.element("input")
            batch.attribute("type", "checkbox", on: input)
            batch.attribute("title", "x", on: input)
            batch.attribute("title", nil, on: input)
            batch.checked(.checked, on: input)
            batch.value("é", on: input)
            let text = batch.text("old")
            batch.data("new", on: text)
            batch.insert(input, into: root, before: nil)
            batch.insert(text, into: root, before: nil)
            memory.apply(batch.drain())
            #expect(memory.html == #"<input type="checkbox" :checked :value="é"></input>new"#)
        }

        @Test
        func `a listener receives its dispatch`() {
            HTML.DOM.Runtime.shared.unmount()
            let memory = HTML.DOM.Memory()
            var batch = HTML.DOM.Batch()
            let root = batch.select("#app")
            let button = batch.element("button")
            batch.listen(.click, 7, on: button)
            batch.insert(button, into: root, before: nil)
            memory.apply(batch.drain())
            var received: [Int32] = []
            let dispatch = HTML.DOM.Loop.dispatch
            defer { HTML.DOM.Loop.dispatch = dispatch }
            HTML.DOM.Loop.dispatch = { received.append($0) }
            memory.fire(.click, on: memory.first("button"))
            #expect(received == [7])
            batch.ignore(.click, 7, on: button)
            memory.apply(batch.drain())
            memory.fire(.click, on: memory.first("button"))
            #expect(received == [7])
        }

        @Test
        func `a string is written behind its length in eight bytes`() {
            HTML.DOM.Runtime.shared.unmount()
            var batch = HTML.DOM.Batch()
            _ = batch.element("p")
            let bytes: [UInt8] = [1, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0x70]
            #expect(batch.drain().map(\.bitPattern) == bytes)
            #expect(HTML.DOM.Script.source.contains("Number(view.getBigInt64(at, true)); at += 8;"))
        }

        @Test
        func `a byte that names no operation gives none`() {
            HTML.DOM.Runtime.shared.unmount()
            for operation in HTML.DOM.Operation.allCases { #expect(HTML.DOM.Operation(Byte(operation)) == operation) }
            #expect(HTML.DOM.Operation(Byte(bitPattern: 0)) == nil)
            #expect(HTML.DOM.Operation(Byte(bitPattern: 16)) == nil)
        }

        @Test
        func `the script handles every operation`() {
            HTML.DOM.Runtime.shared.unmount()
            for operation in HTML.DOM.Operation.allCases {
                #expect(HTML.DOM.Script.source.contains("case \(UInt8(bitPattern: Byte(operation))):"))
            }
        }

        @Test
        func `the script gives a command module an empty argument list`() {
            HTML.DOM.Runtime.shared.unmount()
            #expect(HTML.DOM.Script.source.contains("args_sizes_get(count, size)"))
            #expect(HTML.DOM.Script.source.contains("args_get()"))
        }

        @Test
        func `the script gives a module an empty environment`() {
            HTML.DOM.Runtime.shared.unmount()
            #expect(HTML.DOM.Script.source.contains("environ_sizes_get(count, size)"))
            #expect(HTML.DOM.Script.source.contains("environ_get()"))
        }

        @Test
        func `the script takes the page's own imports and stubs only the rest`() {
            HTML.DOM.Runtime.shared.unmount()
            #expect(HTML.DOM.Script.source.contains("export async function start(url, more = () => ({}))"))
            #expect(HTML.DOM.Script.source.contains("more({ memory: () => memory, exports: () => exports })"))
            #expect(HTML.DOM.Script.source.contains("supplied[from]?.[name]"))
        }
    }
#endif
