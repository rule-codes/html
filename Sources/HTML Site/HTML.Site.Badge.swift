#if Site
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
                    HTML.a(href: .init(value: address)) { HTML.Site.Badge.Label(name, said: said) }
                } else {
                    HTML.span { HTML.Site.Badge.Label(name, said: said) }
                }
            }
            .class(HTML.Site.Class.badge, status.class)
        }
    }
#endif
