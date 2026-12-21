#if DOM
    import Ordinal
    public import Renderer
    public import Renderer_Document

    extension WHATWG.HTML.DOM {

        public final class Sink {

            var open: [WHATWG.HTML.DOM.Virtual]

            var pending: WHATWG.HTML.DOM.Sink.Pending

            var saved: [WHATWG.HTML.DOM.Sink.Pending]

            var scopes: [WHATWG.HTML.DOM.Sink.Scope]

            let style: (WHATWG.HTML.Style.Rule) -> String

            public init(style: @escaping (WHATWG.HTML.Style.Rule) -> String) {
                self.open = [WHATWG.HTML.DOM.Virtual(name: "#root")]
                self.pending = WHATWG.HTML.DOM.Sink.Pending()
                self.saved = []
                self.scopes = []
                self.style = style
            }
        }
    }

    extension WHATWG.HTML.DOM.Sink {

        public var children: [WHATWG.HTML.DOM.Virtual] { open[0].children }

        func key() -> WHATWG.HTML.DOM.Key? {
            guard let last = scopes.indices.last, scopes[last].depth == open.count else { return nil }
            defer { scopes[last].ordinal = scopes[last].ordinal.successor.saturating() }
            return WHATWG.HTML.DOM.Key(scopes[last].identity, scopes[last].ordinal)
        }

        func append(_ virtual: WHATWG.HTML.DOM.Virtual) {
            open[open.endIndex - 1].children.append(virtual)
        }

        func text(_ data: String) {
            append(WHATWG.HTML.DOM.Virtual(name: WHATWG.HTML.DOM.Virtual.text, data: data, key: key()))
        }

        func push(_ name: String, attributes extra: [(name: String, value: String)] = []) {
            var virtual = WHATWG.HTML.DOM.Virtual(name: name, key: key())
            virtual.attributes = extra + pending.attributes
            virtual.listeners = pending.listeners
            open.append(virtual)
            saved.append(pending)
            pending = WHATWG.HTML.DOM.Sink.Pending()
        }

        func pop() {
            guard open.count > 1 else { return }
            let virtual = open.removeLast()
            pending = saved.popLast() ?? WHATWG.HTML.DOM.Sink.Pending()
            append(virtual)
        }

        func save() {
            saved.append(pending)
        }

        func restore() {
            pending = saved.popLast() ?? WHATWG.HTML.DOM.Sink.Pending()
        }

        func set(_ name: String, _ value: String?) {
            guard let value else { return }
            if let index = pending.attributes.firstIndex(where: { $0.name == name }) {
                pending.attributes[index].value = value
            } else {
                pending.attributes.append((name, value))
            }
        }

        func add(_ name: String) {
            if let index = pending.attributes.firstIndex(where: { $0.name == "class" }) {
                pending.attributes[index].value += " " + name
            } else {
                pending.attributes.append(("class", name))
            }
        }

        func single(_ name: String, attributes: [(name: String, value: String)] = []) {
            push(name, attributes: attributes)
            pop()
        }

        static func name(_ role: Renderer.Document.Semantic.Block?) -> String {
            switch role {
            case .heading(let level): "h\(level)"
            case .paragraph: "p"
            case .blockquote: "blockquote"
            case .section: "section"
            case .pre: "pre"
            case .table: "table"
            case .row: "tr"
            case .cell(header: true): "th"
            case .cell(header: false): "td"
            case nil: "div"
            }
        }

        static func name(_ role: Renderer.Document.Semantic.Inline?) -> String {
            switch role {
            case .emphasis: "em"
            case .strong: "strong"
            case .code: "code"
            case nil: "span"
            }
        }
    }

    extension WHATWG.HTML.DOM.Sink {

        public var context: Renderer.Document.Context {
            Renderer.Document.Context(
                text: { self.text($0) },
                break: Renderer.Document.Break(
                    line: { self.single("br") },
                    thematic: { self.single("hr") },
                    page: {}
                ),
                image: { self.single("img", attributes: [("src", $0), ("alt", $1)]) },
                push: Renderer.Document.Push(
                    block: { role, _ in self.push(Self.name(role)) },
                    inline: { role, _ in self.push(Self.name(role)) },
                    list: { kind, _ in self.push(kind == .ordered ? "ol" : "ul") },
                    item: { self.push("li") },
                    link: { self.push("a", attributes: [("href", $0)]) },
                    attributes: { self.save() },
                    element: { name, _, _, _ in self.push(name) },
                    style: { self.save() },
                    identity: { self.scopes.append(WHATWG.HTML.DOM.Sink.Scope(identity: $0, depth: self.open.count, ordinal: .zero)) }
                ),
                pop: Renderer.Document.Pop(
                    block: { self.pop() },
                    inline: { self.pop() },
                    list: { self.pop() },
                    item: { self.pop() },
                    link: { self.pop() },
                    attributes: { self.restore() },
                    element: { _ in self.pop() },
                    style: { self.restore() },
                    identity: { _ = self.scopes.popLast() }
                ),
                setAttribute: { self.set($0, $1) },
                addClass: { self.add($0) },
                registerStyle: { declaration, atRule, selector, pseudo in
                    self.style(
                        WHATWG.HTML.Style.Rule(
                            declaration: declaration,
                            atRule: atRule.map { WHATWG.HTML.Style.Rule.At(rawValue: $0) },
                            selector: selector.map { WHATWG.HTML.Selector(rawValue: $0) },
                            pseudo: pseudo.map { WHATWG.HTML.Pseudo(rawValue: $0) }
                        )
                    )
                },
                listen: { self.pending.listeners.append($0) }
            )
        }
    }
#endif
