#if CSS
    import CSS
    public import HTML

    extension HTML.Site {
        /// One hidden field of a form: its name and its value.
        public struct Field: Sendable, Hashable {
            public var name: String
            public var value: String

            public init(name: String, value: String) {
                self.name = name
                self.value = value
            }
        }
    }

    extension HTML.Site.Field: HTML.View {
        public var body: some HTML.View {
            HTML.Tag.Element<Never>(tag: "input")
                .attribute("type", "hidden")
                .attribute("name", name)
                .attribute("value", value)
        }
    }
#endif
