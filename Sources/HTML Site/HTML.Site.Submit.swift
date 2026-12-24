#if Site
    import CSS
    public import HTML

    extension HTML.Site {
        public struct Submit: Sendable, Hashable {
            public var label: String
            public var name: String?
            public var value: String?

            public init(_ label: String, name: String? = nil, value: String? = nil) {
                self.label = label
                self.name = name
                self.value = value
            }
        }
    }

    extension HTML.Site.Submit: HTML.View {
        public var body: some HTML.View {
            HTML.Tag.Element(for: WHATWG.HTML.Button.Element.self) { label }
                .attribute("type", "submit")
                .attribute("name", name)
                .attribute("value", value)
        }
    }
#endif
