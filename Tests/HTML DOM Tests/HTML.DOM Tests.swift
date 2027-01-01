#if Memory
    import HTML
    import HTML_DOM
    import HTML_DOM_Test_Support
    import Optic
    import Testing

    @Observable
    final class Model {
        var count = 0
        var name = "Ada"
        var done = false
        var rows: [Int] = [1, 2, 3]
    }

    struct Counter: HTML.View {
        let model: Model

        var body: some HTML.View {
            HTML.div {
                HTML.p { "Count: \(model.count)" }
                HTML.button { "+" }
                    .on(.click) { model.count += 1 }
            }
        }
    }

    struct Rows: HTML.View {
        let model: Model

        var body: some HTML.View {
            HTML.ul {
                HTML.ForEach(
                    model.rows,
                    id: { $0 },
                    content: { row in
                        HTML.li { "\(row)" }
                    }
                )
            }
        }
    }

    struct Form: HTML.View {
        let model: Model

        var body: some HTML.View {
            HTML.div {
                HTML.input.text()
                    .value(Optic<Void, Void, String, String>.Lens(get: { _ in model.name }, set: { _, new in model.name = new }))
                HTML.input.checkbox
                    .checked(Optic<Void, Void, Bool, Bool>.Lens(get: { _ in model.done }, set: { _, new in model.done = new }))
                HTML.p { "\(model.name) \(model.done ? "done" : "open")" }
            }
        }
    }

    @Suite
    enum `HTML.DOM Tests` {}

    extension `HTML.DOM Tests` {
        @MainActor
        @Suite
        struct `A mounted view renders once and patches only what changed` {}
    }

    extension `HTML.DOM Tests`.`A mounted view renders once and patches only what changed` {

        @Test
        func `mount renders the view in one flush`() {
            HTML.DOM.Runtime.shared.unmount()
            let memory = HTML.DOM.Memory()
            let model = Model()
            HTML.DOM.mount(in: "#app", host: memory.host) { Counter(model: model) }
            #expect(memory.html == "<div><p>Count: 0</p><button>+</button></div>")
            #expect(memory.flushes == 1)
        }

        @Test
        func `a click changes state and only the changed text is patched`() {
            HTML.DOM.Runtime.shared.unmount()
            let memory = HTML.DOM.Memory()
            let model = Model()
            HTML.DOM.mount(in: "#app", host: memory.host) { Counter(model: model) }
            let before = memory.operations
            memory.fire(.click, on: memory.first("button"))
            #expect(model.count == 1)
            #expect(memory.scheduled == 1)
            HTML.DOM.Loop.tick()
            #expect(memory.html == "<div><p>Count: 1</p><button>+</button></div>")
            #expect(memory.operations - before == 1)
        }

        @Test
        func `several changes before a tick render once`() {
            HTML.DOM.Runtime.shared.unmount()
            let memory = HTML.DOM.Memory()
            let model = Model()
            let mount = HTML.DOM.mount(in: "#app", host: memory.host) { Counter(model: model) }
            model.count = 5
            model.count = 6
            #expect(memory.scheduled == 1)
            HTML.DOM.Loop.tick()
            #expect(mount.renders == 2)
            #expect(memory.html == "<div><p>Count: 6</p><button>+</button></div>")
        }

        @Test
        func `a change after unmounting asks no host and disturbs no later mount`() {
            HTML.DOM.Runtime.shared.unmount()
            let old = HTML.DOM.Memory()
            let model = Model()
            HTML.DOM.mount(in: "#app", host: old.host) { Counter(model: model) }
            HTML.DOM.Runtime.shared.unmount()
            let memory = HTML.DOM.Memory()
            let mount = HTML.DOM.mount(in: "#app", host: memory.host) { Counter(model: Model()) }
            model.count = 1
            #expect(old.scheduled == 0)
            #expect(memory.scheduled == 0)
            HTML.DOM.Loop.tick()
            #expect(mount.renders == 1)
        }

        @Test
        func `a mount that is unmounted before its tick is not rendered again`() {
            HTML.DOM.Runtime.shared.unmount()
            let memory = HTML.DOM.Memory()
            let model = Model()
            let mount = HTML.DOM.mount(in: "#app", host: memory.host) { Counter(model: model) }
            model.count = 1
            HTML.DOM.Runtime.shared.unmount()
            HTML.DOM.Loop.tick()
            #expect(memory.scheduled == 1)
            #expect(mount.renders == 1)
        }

        @Test
        func `a tick without a change does nothing`() {
            HTML.DOM.Runtime.shared.unmount()
            let memory = HTML.DOM.Memory()
            let model = Model()
            let mount = HTML.DOM.mount(in: "#app", host: memory.host) { Counter(model: model) }
            HTML.DOM.Loop.tick()
            #expect(mount.renders == 1)
            #expect(memory.flushes == 1)
        }

        @Test
        func `state the view did not read does not re-render`() {
            HTML.DOM.Runtime.shared.unmount()
            let memory = HTML.DOM.Memory()
            let model = Model()
            HTML.DOM.mount(in: "#app", host: memory.host) { Counter(model: model) }
            model.name = "Grace"
            #expect(memory.scheduled == 0)
        }

        @Test
        func `keyed rows keep their elements when reordered`() {
            HTML.DOM.Runtime.shared.unmount()
            let memory = HTML.DOM.Memory()
            let model = Model()
            HTML.DOM.mount(in: "#app", host: memory.host) { Rows(model: model) }
            let before = memory.first("ul").children
            let operations = memory.operations
            model.rows = [3, 1, 2]
            HTML.DOM.Loop.tick()
            let after = memory.first("ul").children
            #expect(memory.html == "<ul><li>3</li><li>1</li><li>2</li></ul>")
            #expect(after[0] === before[2])
            #expect(after[1] === before[0])
            #expect(after[2] === before[1])
            #expect(memory.operations - operations == 1)
        }

        @Test
        func `keyed rows are added and removed in place`() {
            HTML.DOM.Runtime.shared.unmount()
            let memory = HTML.DOM.Memory()
            let model = Model()
            HTML.DOM.mount(in: "#app", host: memory.host) { Rows(model: model) }
            let three = memory.first("ul").children[2]
            model.rows = [3, 4]
            HTML.DOM.Loop.tick()
            #expect(memory.html == "<ul><li>3</li><li>4</li></ul>")
            #expect(memory.first("ul").children[0] === three)
        }

        @Test
        func `value and checked bindings write back and re-render`() {
            HTML.DOM.Runtime.shared.unmount()
            let memory = HTML.DOM.Memory()
            let model = Model()
            HTML.DOM.mount(in: "#app", host: memory.host) { Form(model: model) }
            let inputs = memory.first("div").children
            memory.fire(.input, on: inputs[0], target: HTML.DOM.Target(value: "Grace"))
            memory.fire(.change, on: inputs[1], target: HTML.DOM.Target(checkedness: .checked))
            HTML.DOM.Loop.tick()
            #expect(model.name == "Grace")
            #expect(model.done)
            #expect(memory.first("p").children.first?.data == "Grace done")
            #expect(inputs[0].value == "Grace")
            #expect(inputs[1].checkedness == .checked)
        }

        @Test
        func `listeners are reused across renders`() {
            HTML.DOM.Runtime.shared.unmount()
            let memory = HTML.DOM.Memory()
            let model = Model()
            HTML.DOM.mount(in: "#app", host: memory.host) { Counter(model: model) }
            let button = memory.first("button")
            for _ in 0..<3 {
                memory.fire(.click, on: button)
                HTML.DOM.Loop.tick()
            }
            #expect(model.count == 3)
            #expect(HTML.DOM.Runtime.shared.listeners == 1)
            #expect(button.listeners.count == 1)
        }

        @Test
        func `an attribute, a listener and an element that a render drops leave the page`() {
            HTML.DOM.Runtime.shared.unmount()
            let memory = HTML.DOM.Memory()
            let model = Model()
            HTML.DOM.mount(in: "#app", host: memory.host) {
                HTML.div {
                    HTML.button { "+" }
                        .on(.click) { model.count += 1 }
                        .attribute("title", model.done ? nil : "Add")
                    if !model.done { HTML.button { "-" }.on(.click) { model.count -= 1 } }
                }
            }
            #expect(HTML.DOM.Runtime.shared.listeners == 2)
            model.done = true
            HTML.DOM.Loop.tick()
            #expect(memory.html == "<div><button>+</button></div>")
            #expect(HTML.DOM.Runtime.shared.listeners == 1)
            model.done = false
            HTML.DOM.Loop.tick()
            #expect(memory.html == #"<div><button title="Add">+</button><button>-</button></div>"#)
            #expect(HTML.DOM.Runtime.shared.listeners == 2)
            memory.fire(.click, on: memory.first("div").children[1])
            #expect(model.count == -1)
        }

        @Test
        func `mounting replaces what the page held`() {
            HTML.DOM.Runtime.shared.unmount()
            let memory = HTML.DOM.Memory()
            memory.root.children = [HTML.DOM.Memory.Element(name: "p", data: "")]
            HTML.DOM.mount(in: "#app", host: memory.host) { HTML.b { "new" } }
            #expect(memory.html == "<b>new</b>")
        }

        @Test
        func `an unchanged attribute is not written again, and a changed one is`() {
            HTML.DOM.Runtime.shared.unmount()
            let memory = HTML.DOM.Memory()
            let model = Model()
            HTML.DOM.mount(in: "#app", host: memory.host) {
                HTML.p { "text" }.attribute("title", model.name).attribute("lang", "en")
            }
            let first = memory.operations
            model.name = "Grace"
            HTML.DOM.Loop.tick()
            #expect(memory.operations - first == 1)
            #expect(memory.html == #"<p title="Grace" lang="en">text</p>"#)
        }

        @Test
        func `the state of a control is a property, never an attribute`() {
            HTML.DOM.Runtime.shared.unmount()
            let memory = HTML.DOM.Memory()
            let model = Model()
            HTML.DOM.mount(in: "#app", host: memory.host) {
                if model.done {
                    HTML.Tag.Element(for: WHATWG.HTML.Input.Element.self) { HTML.Empty() }.attribute("type", "checkbox").attribute("title", "x")
                } else {
                    HTML.Tag.Element(for: WHATWG.HTML.Input.Element.self) { HTML.Empty() }.attribute("type", "checkbox").attribute("title", "x").attribute("value", "v").attribute("checked", "")
                }
            }
            let input = memory.first("input")
            #expect(input.attributes.map(\.name).sorted() == ["title", "type"])
            #expect(input.value == "v")
            #expect(input.checkedness == .checked)
            let first = memory.operations
            model.done = true
            HTML.DOM.Loop.tick()
            #expect(memory.first("input").checkedness == .unchecked)
            #expect(memory.operations - first == 1)
        }

        @Test
        func `a row that moves shows its new text`() {
            HTML.DOM.Runtime.shared.unmount()
            let memory = HTML.DOM.Memory()
            let model = Model()
            HTML.DOM.mount(in: "#app", host: memory.host) {
                HTML.ul {
                    HTML.ForEach(model.rows, id: { $0 }, content: { row in HTML.li { "\(row) \(model.name)" } })
                }
            }
            model.rows = [3, 1, 2]
            model.name = "Grace"
            HTML.DOM.Loop.tick()
            #expect(memory.html == "<ul><li>3 Grace</li><li>1 Grace</li><li>2 Grace</li></ul>")
        }

        @Test
        func `a listener inside an element that goes is removed, and its id is used again`() {
            HTML.DOM.Runtime.shared.unmount()
            let memory = HTML.DOM.Memory()
            let model = Model()
            HTML.DOM.mount(in: "#app", host: memory.host) {
                HTML.div {
                    if !model.done { HTML.p { HTML.button { "+" }.on(.click) { model.count += 1 } } }
                }
            }
            let id = memory.first("button").listeners.first?.listener
            model.done = true
            HTML.DOM.Loop.tick()
            #expect(HTML.DOM.Runtime.shared.listeners == 0)
            model.done = false
            HTML.DOM.Loop.tick()
            #expect(memory.first("button").listeners.first?.listener == id)
        }

        @Test
        func `unmounting forgets the mounts, the ids and the timers`() {
            HTML.DOM.Runtime.shared.unmount()
            let memory = HTML.DOM.Memory()
            let model = Model()
            HTML.DOM.mount(in: "#app", host: memory.host) {
                HTML.div { if !model.done { HTML.button { "+" }.on(.click) {} } }
            }
            memory.elapsed = .seconds(3)
            #expect(HTML.DOM.Runtime.shared.elapsed == .seconds(3))
            HTML.DOM.Runtime.shared.after(.zero) {}
            model.done = true
            HTML.DOM.Loop.tick()
            HTML.DOM.Runtime.shared.unmount()
            #expect(HTML.DOM.Runtime.shared.elapsed == .zero)
            #expect(HTML.DOM.Runtime.shared.scheduled == 0)
            HTML.DOM.mount(in: "#app", host: HTML.DOM.Memory().host) {
                HTML.div {
                    HTML.button { "a" }.on(.click) {}
                    HTML.button { "b" }.on(.click) {}
                }
            }
            #expect(HTML.DOM.Runtime.shared.listeners == 2)
        }

        @Test
        func `an element that stays but stops listening loses its listener`() {
            HTML.DOM.Runtime.shared.unmount()
            let memory = HTML.DOM.Memory()
            let model = Model()
            HTML.DOM.mount(in: "#app", host: memory.host) {
                if model.done {
                    HTML.button { "+" }
                } else {
                    HTML.button { "+" }.on(.click) { model.count += 1 }
                }
            }
            let button = memory.first("button")
            model.done = true
            HTML.DOM.Loop.tick()
            #expect(memory.first("button") === button)
            #expect(button.listeners.isEmpty)
            #expect(HTML.DOM.Runtime.shared.listeners == 0)
        }

        @Test
        func `two mounts that change together ask for one tick, which renders both`() {
            HTML.DOM.Runtime.shared.unmount()
            let first = HTML.DOM.Memory()
            let second = HTML.DOM.Memory()
            let model = Model()
            HTML.DOM.mount(in: "#a", host: first.host) { Counter(model: model) }
            HTML.DOM.mount(in: "#b", host: second.host) { Counter(model: model) }
            model.count = 1
            #expect(first.scheduled + second.scheduled == 1)
            HTML.DOM.Loop.tick()
            #expect(first.html == "<div><p>Count: 1</p><button>+</button></div>")
            #expect(second.html == first.html)
        }

        @Test
        func `a listener that stays runs the action of the last render`() {
            HTML.DOM.Runtime.shared.unmount()
            let memory = HTML.DOM.Memory()
            let model = Model()
            var seen: [Int] = []
            HTML.DOM.mount(in: "#app", host: memory.host) {
                let count = model.count
                return HTML.button { "\(count)" }.on(.click) { seen.append(count) }
            }
            model.count = 7
            HTML.DOM.Loop.tick()
            memory.fire(.click, on: memory.first("button"))
            #expect(seen == [7])
        }

        @Test
        func `each round of changes asks for a tick of its own, also after unmounting`() {
            HTML.DOM.Runtime.shared.unmount()
            let memory = HTML.DOM.Memory()
            let model = Model()
            HTML.DOM.mount(in: "#app", host: memory.host) { Counter(model: model) }
            model.count = 1
            HTML.DOM.Loop.tick()
            model.count = 2
            #expect(memory.scheduled == 2)
            HTML.DOM.Runtime.shared.unmount()
            let next = HTML.DOM.Memory()
            HTML.DOM.mount(in: "#app", host: next.host) { Counter(model: model) }
            model.count = 3
            #expect(next.scheduled == 1)
        }

        @Test
        func `an element listens alone, and its neighbour does not`() {
            HTML.DOM.Runtime.shared.unmount()
            let memory = HTML.DOM.Memory()
            HTML.DOM.mount(in: "#app", host: memory.host) {
                HTML.button { "a" }.on(.click) {}
                HTML.button { "b" }
            }
            #expect(memory.root.children.map(\.listeners.count) == [1, 0])
        }

        @Test
        func `the same view renders to a string on the server`() throws {
            HTML.DOM.Runtime.shared.unmount()
            let model = Model()
            #expect(try String(Counter(model: model)).contains("<button>+</button>"))
        }
    }
#endif
