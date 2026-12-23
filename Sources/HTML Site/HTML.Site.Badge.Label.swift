#if Site
    import CSS
    public import HTML

    extension HTML.Site.Badge {
        public struct Label: Sendable, Hashable {
            public var name: String
            public var said: String

            public init(_ name: String, said: String) {
                self.name = name
                self.said = said
            }
        }
    }

    extension HTML.Site.Badge.Label: HTML.View {
        public var body: some HTML.View {
            HTML.span {
                HTML.span { "" }.class(HTML.Site.Class.dot).attribute("aria-hidden", "true")
                HTML.span { name }.class(HTML.Site.Class.channel)
                HTML.span { said }.class(HTML.Site.Class.state)
            }
        }
    }
#endif
