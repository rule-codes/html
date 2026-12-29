#if Site
    public import HTML_CSS

    extension HTML.Site.Finder {
        public struct Option<Art: HTML.View> {
            public let address: String
            public let name: String
            public let note: String?
            public let kind: String?
            public let art: Art

            public init(_ address: String, name: String, note: String? = nil, kind: String? = nil, @HTML.Builder art: () -> Art) {
                self.address = address
                self.name = name
                self.note = note
                self.kind = kind
                self.art = art()
            }
        }
    }

    extension HTML.Site.Finder.Option: Sendable where Art: Sendable {}

    extension HTML.Site.Finder.Option: HTML.View {
        public var body: some HTML.View {
            HTML.a(href: .init(value: address)) {
                art
                HTML.span {
                    HTML.b { name }
                    if let note {
                        HTML.small { note }
                    }
                }
                .class(HTML.Site.Class.ftext)
                if let kind {
                    HTML.span { kind }.class(HTML.Site.Class.fkind)
                }
            }
            .class(HTML.Site.Class.fopt)
            .attribute("role", "option")
        }
    }

    extension HTML.Site.Finder.Option where Art == HTML.Site.Finder.Art {
        public init(_ address: String, name: String, note: String? = nil, kind: String? = nil, glyph: HTML.Drawing? = nil) {
            self.init(address, name: name, note: note, kind: kind) { HTML.Site.Finder.Art(glyph) }
        }
    }

    extension HTML.Site.Finder.Option: Swift.Equatable where Art: Swift.Equatable {}
    extension HTML.Site.Finder.Option: Swift.Hashable where Art: Swift.Hashable {}
#endif
