#if Memory && CSS
    import HTML
    import HTML_CSS
    @testable import HTML_DOM
    import HTML_DOM_Test_Support
    import Renderer
    import Renderer_Document
    import Testing
    import WHATWG_HTML

    extension `HTML.DOM Tests` {
        @MainActor
        @Suite
        struct `A sink records document events as virtual nodes` {}
    }

    extension `HTML.DOM Tests`.`A sink records document events as virtual nodes` {

        private func outline(_ nodes: [HTML.DOM.Virtual]) -> String {
            nodes.map { node in
                if node.name == HTML.DOM.Virtual.text { return node.data }
                let attributes = node.attributes.map { " \($0.name)=\($0.value)" }.joined()
                return "<\(node.name)\(attributes)>\(outline(node.children))</\(node.name)>"
            }.joined()
        }

        @Test
        func `text, breaks and images are leaves`() {
            HTML.DOM.Runtime.shared.unmount()
            let sink = HTML.DOM.Sink(style: { _ in "" })
            let context = sink.context
            context.text("a")
            context.break.line()
            context.break.thematic()
            context.break.page()
            context.image("s.png", "S")
            #expect(outline(sink.children) == "a<br></br><hr></hr><img src=s.png alt=S></img>")
        }

        @Test
        func `each block and inline role takes its element name`() {
            HTML.DOM.Runtime.shared.unmount()
            let sink = HTML.DOM.Sink(style: { _ in "" })
            let context = sink.context
            let blocks: [Renderer.Document.Semantic.Block?] = [
                .heading(level: 2), .paragraph, .blockquote, .section, .pre, .table, .row,
                .cell(header: true), .cell(header: false), nil,
            ]
            for role in blocks {
                context.push.block(role: role, style: .empty)
                context.pop.block()
            }
            for role in [Renderer.Document.Semantic.Inline.emphasis, .strong, .code, nil] {
                context.push.inline(role: role, style: .empty)
                context.pop.inline()
            }
            #expect(
                sink.children.map(\.name)
                    == ["h2", "p", "blockquote", "section", "pre", "table", "tr", "th", "td", "div", "em", "strong", "code", "span"]
            )
        }

        @Test
        func `lists, items, links and elements nest what is pushed inside them`() {
            HTML.DOM.Runtime.shared.unmount()
            let sink = HTML.DOM.Sink(style: { _ in "" })
            let context = sink.context
            context.push.list(kind: .ordered)
            context.push.item()
            context.push.link("/a")
            context.text("x")
            context.pop.link()
            context.pop.item()
            context.pop.list()
            context.push.list(kind: .unordered)
            context.pop.list()
            context.push.element(tagName: "aside", display: .block, kind: .void, whitespace: .preserved)
            context.pop.element(display: .block)
            #expect(outline(sink.children) == "<ol><li><a href=/a>x</a></li></ol><ul></ul><aside></aside>")
        }

        @Test
        func `attributes and classes apply to the next element only and are restored`() {
            HTML.DOM.Runtime.shared.unmount()
            let sink = HTML.DOM.Sink(style: { _ in "" })
            let context = sink.context
            context.push.attributes()
            context.set(attribute: "id", "one")
            context.set(attribute: "id", "two")
            context.set(attribute: "title", nil)
            context.add(class: "a")
            context.add(class: "b")
            context.push.block(role: .paragraph, style: .empty)
            context.pop.block()
            context.pop.attributes()
            context.push.style()
            context.pop.style()
            context.push.block(role: .paragraph, style: .empty)
            context.pop.block()
            #expect(outline(sink.children) == "<p id=two class=a b></p><p></p>")
        }

        @Test
        func `ten names set from the outermost call in keep the order written, each once`() {
            HTML.DOM.Runtime.shared.unmount()
            let sink = HTML.DOM.Sink(style: { _ in "" })
            let context = sink.context
            for name in ["c9", "c8", "c7", "c6", "c5", "c4", "c3", "c2", "c1", "c0", "c9"] {
                context.set(attribute: "class", name)
            }
            context.add(class: "c0")
            context.push.block(role: .paragraph, style: .empty)
            context.pop.block()
            #expect(outline(sink.children) == "<p class=c9 c0 c1 c2 c3 c4 c5 c6 c7 c8></p>")
        }

        @Test
        func `a restore or a pop with nothing saved leaves no attributes`() {
            HTML.DOM.Runtime.shared.unmount()
            let sink = HTML.DOM.Sink(style: { _ in "" })
            let context = sink.context
            context.pop.attributes()
            context.pop.block()
            context.push.block(role: .paragraph, style: .empty)
            context.pop.attributes()
            context.pop.block()
            #expect(outline(sink.children) == "<p></p>")
        }

        @Test
        func `an attribute set around an element comes back after it`() {
            HTML.DOM.Runtime.shared.unmount()
            let sink = HTML.DOM.Sink(style: { _ in "" })
            let context = sink.context
            context.push.attributes()
            context.set(attribute: "title", "a")
            context.push.attributes()
            context.set(attribute: "id", "b")
            context.push.block(role: .paragraph, style: .empty)
            context.pop.block()
            context.pop.attributes()
            context.push.inline(role: .emphasis, style: .empty)
            context.pop.inline()
            context.pop.attributes()
            #expect(outline(sink.children) == "<p title=a id=b></p><em title=a></em>")
        }

        @Test
        func `an identity keys its direct children in order`() {
            HTML.DOM.Runtime.shared.unmount()
            let sink = HTML.DOM.Sink(style: { _ in "" })
            let context = sink.context
            context.push.identity(.init(1))
            context.text("a")
            context.text("b")
            context.pop.identity()
            context.text("c")
            let keys = sink.children.map(\.key)
            #expect(keys[0] != nil)
            #expect(keys[1] != nil)
            #expect(keys[0] != keys[1])
            #expect(keys[2] == nil)
        }

        @Test
        func `a registered style and a listener reach the sink`() {
            HTML.DOM.Runtime.shared.unmount()
            var rules: [HTML.Style.Rule] = []
            let sink = HTML.DOM.Sink(style: {
                rules.append($0)
                return "named"
            })
            let context = sink.context
            let name = context.register(style: "color:red", atRule: "@media print", selector: "main", pseudo: ":hover")
            context.listen(Renderer.Document.Listener("click", handle: { _ in }))
            context.push.block(role: nil, style: .empty)
            context.pop.block()
            #expect(name == "named")
            #expect(rules.count == 1)
            #expect(sink.children.first?.listeners.map(\.name) == ["click"])
        }
    }

    extension `HTML.DOM Tests` {
        @MainActor
        @Suite
        struct `A mount registers styles and the runtime reaches its host` {}
    }

    extension `HTML.DOM Tests`.`A mount registers styles and the runtime reaches its host` {

        @Test
        func `a view's inline style becomes one rule in the page`() {
            HTML.DOM.Runtime.shared.unmount()
            let memory = HTML.DOM.Memory()
            HTML.DOM.mount(in: "#app", host: memory.host) {
                HTML.p { "a" }.css.inlineStyle("color", "red")
            }
            #expect(memory.rules.count == 1)
            #expect(memory.rules.first?.contains("color:red") == true)
        }

        @Test
        func `a rule is written once, with its selector, pseudo class and at-rule`() {
            HTML.DOM.Runtime.shared.unmount()
            let memory = HTML.DOM.Memory()
            let mount = HTML.DOM.mount(in: "#app", host: memory.host) { HTML.p { "a" } }
            let rule = HTML.Style.Rule(
                declaration: "color:red",
                atRule: .init(rawValue: "@media print"),
                selector: .init(rawValue: "main"),
                pseudo: .init(rawValue: ":hover")
            )
            let name = mount.register(rule)
            #expect(mount.register(rule) == name)
            mount.update()
            #expect(memory.rules == ["@media print{main .\(name):hover{color:red}}"])
        }

        @Test
        func `a listener that a render drops is removed from the runtime`() {
            HTML.DOM.Runtime.shared.unmount()
            let memory = HTML.DOM.Memory()
            let model = Model()
            let mount = HTML.DOM.mount(in: "#app", host: memory.host) {
                HTML.div {
                    if model.done {
                        HTML.p { "gone" }
                    } else {
                        HTML.button { "+" }.on(.click) { model.count += 1 }
                    }
                }
            }
            model.done = true
            mount.update()
            #expect(HTML.DOM.Runtime.shared.listeners == 0)
        }

        @Test
        func `a mount the runtime no longer holds still renders`() {
            HTML.DOM.Runtime.shared.unmount()
            let memory = HTML.DOM.Memory()
            let mount = HTML.DOM.mount(in: "#app", host: memory.host) { HTML.p { "a" } }
            HTML.DOM.Runtime.shared.unmount()
            mount.update()
            #expect(mount.renders == 2)
        }

        @Test
        func `without a mount the runtime's host does nothing`() {
            HTML.DOM.Runtime.shared.unmount()
            let runtime = HTML.DOM.Runtime.shared
            let host = runtime.host
            host.flush([])
            host.schedule()
            #expect(host.target().value.isEmpty)
            #expect(runtime.elapsed == .zero)
            runtime.after(.zero) {}
            #expect(runtime.scheduled == 1)
        }
    }
#endif
