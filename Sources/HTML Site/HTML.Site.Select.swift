#if Site
    import CSS
    public import HTML

    extension HTML.Site {
        public struct Select: Sendable, Hashable {
            public var label: String
            public var name: String
            public var id: String
            public var options: [Option]
            public var chosen: String

            public init(_ label: String, name: String, id: String? = nil, options: [Option], chosen: String = "") {
                self.label = label
                self.name = name
                self.id = id ?? name
                self.options = options
                self.chosen = chosen
            }
        }
    }

    extension HTML.Site.Select: HTML.View {
        public var body: some HTML.View {
            HTML.div {
                HTML.Tag.Element(for: WHATWG.HTML.Label.Element.self) { label }
                    .attribute("for", id)
                HTML.Tag.Element(for: WHATWG.HTML.Select.Element.self) {
                    for option in options {
                        HTML.Tag.Element(for: WHATWG.HTML.Option.Element.self) { option.label }
                            .attribute("value", option.value)
                            .attribute("selected", option.value == chosen ? "selected" : nil)
                    }
                }
                .class(HTML.Site.Class.entry)
                .attribute("id", id)
                .attribute("name", name)
            }
            .class(HTML.Site.Class.input)
        }
    }
#endif
