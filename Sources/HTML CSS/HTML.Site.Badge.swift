#if CSS
    import CSS
    public import HTML

    extension HTML.Site {
        public struct Badge: Sendable, Hashable {
            public var name: String
            public var said: String
            public var status: Status
            public var address: String?

            public init(_ name: String, said: String, status: Status, address: String? = nil) {
                self.name = name
                self.said = said
                self.status = status
                self.address = address
            }
        }
    }

    extension HTML.Site.Badge: HTML.View {
        public var body: some HTML.View {
            HTML.span {
                if let address, !address.isEmpty {
                    HTML.a(href: .init(value: address)) { label }
                } else {
                    HTML.span { label }
                }
            }
            .class(HTML.Site.Class.badge, status.class)
        }

        var label: some HTML.View {
            HTML.span {
                HTML.span { "" }.class(HTML.Site.Class.dot).attribute("aria-hidden", "true")
                HTML.span { name }.class(HTML.Site.Class.channel)
                HTML.span { said }.class(HTML.Site.Class.state)
            }
        }
    }
#endif
