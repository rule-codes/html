#if DOM
    import HTML
    import Ordinal
    public import Renderer
    public import Renderer_Document

    extension HTML.DOM {

        public final class Sink {

            public private(set) var children: [HTML.DOM.Virtual]

            var open: [HTML.DOM.Virtual]

            var pending: HTML.DOM.Sink.Pending

            var saved: [HTML.DOM.Sink.Pending]

            var scopes: [HTML.DOM.Sink.Scope]

            let style: (HTML.Style.Rule) -> String

            public init(style: @escaping (HTML.Style.Rule) -> String) {
                self.children = []
                self.open = []
                self.pending = HTML.DOM.Sink.Pending()
                self.saved = []
                self.scopes = []
                self.style = style
            }
        }
    }

    extension HTML.DOM.Sink {

        func key() -> HTML.DOM.Key? {
            guard var scope = scopes.last, scope.depth == open.count else { return nil }
            _ = scopes.popLast()
            defer {
                scope.ordinal = scope.ordinal.successor.saturating()
                scopes.append(scope)
            }
            return HTML.DOM.Key(scope.identity, scope.ordinal)
        }

        func append(_ virtual: HTML.DOM.Virtual) {
            if var parent = open.popLast() {
                parent.children.append(virtual)
                open.append(parent)
            } else {
                children.append(virtual)
            }
        }

        func text(_ data: String) {
            append(HTML.DOM.Virtual(name: HTML.DOM.Virtual.text, data: data, key: key()))
        }

        func push(_ name: String, attributes extra: [(name: String, value: String)] = []) {
            var virtual = HTML.DOM.Virtual(name: name, key: key())
            virtual.attributes = extra + pending.attributes
            virtual.listeners = pending.listeners
            open.append(virtual)
            saved.append(pending)
            pending = HTML.DOM.Sink.Pending()
        }

        func pop() {
            guard let virtual = open.popLast() else { return }
            pending = saved.popLast() ?? HTML.DOM.Sink.Pending()
            append(virtual)
        }

        func save() {
            saved.append(pending)
        }

        func restore() {
            pending = saved.popLast() ?? HTML.DOM.Sink.Pending()
        }

        func set(_ name: String, _ value: String?) {
            guard let value else { return }
            let index = pending.attributes.firstIndex(where: { $0.name == name })
            let written = name == "class" ? HTML.Context.Attributes.classes(value, index.map { pending.attributes[$0].value }) : value
            if let index {
                pending.attributes[index].value = written
            } else {
                pending.attributes.append((name, written))
            }
        }

        func add(_ name: String) {
            if let index = pending.attributes.firstIndex(where: { $0.name == "class" }) {
                pending.attributes[index].value = HTML.Context.Attributes.classes(pending.attributes[index].value, name)
            } else {
                pending.attributes.append(("class", HTML.Context.Attributes.classes(name, nil)))
            }
        }

        func single(_ name: String, attributes: [(name: String, value: String)] = []) {
            push(name, attributes: attributes)
            pop()
        }
    }

    extension HTML.DOM.Sink {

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
                    block: { role, _ in self.push(HTML.Context.tagName(forBlock: role)) },
                    inline: { role, _ in self.push(HTML.Context.tagName(forInline: role)) },
                    list: { kind, _ in self.push(kind == .ordered ? "ol" : "ul") },
                    item: { self.push("li") },
                    link: { self.push("a", attributes: [("href", $0)]) },
                    attributes: { self.save() },
                    element: { name, _, _, _ in self.push(name) },
                    style: { self.save() },
                    identity: { self.scopes.append(HTML.DOM.Sink.Scope(identity: $0, depth: self.open.count, ordinal: .zero)) }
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
                        HTML.Style.Rule(
                            declaration: declaration,
                            atRule: atRule.map { HTML.Style.Rule.At(rawValue: $0) },
                            selector: selector.map { HTML.Selector(rawValue: $0) },
                            pseudo: pseudo.map { HTML.Pseudo(rawValue: $0) }
                        )
                    )
                },
                listen: { self.pending.listeners.append($0) }
            )
        }
    }
#endif
